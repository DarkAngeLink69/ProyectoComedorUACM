package controlador;

import modelo.Menu;
import controlador.Conexion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author djva6
 */
public class MenuDAO {

    public List<Menu> listarMenus(int idUsuario, String plantel, String fecha) throws SQLException {
        if (fecha == null || fecha.isEmpty()) {
            fecha = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
        }
        return listarMenusPorRango(idUsuario, plantel, fecha, fecha);
    }

    public List<Menu> listarMenusPorRango(int idUsuario, String plantel, String fechaInicio, String fechaFin) throws SQLException {
        List<Menu> lista = new ArrayList<>();

        String sql = "SELECT idmenu, tipo, fecha, plato_principal, guarnicion, entrada, acompañamiento, bebida, postre, plantel "
                + "FROM tmenu "
                + "WHERE plantel = ? AND fecha BETWEEN ? AND ? "
                + "ORDER BY fecha, CASE tipo WHEN 'Desayuno' THEN 1 WHEN 'Comida' THEN 2 END, idmenu ASC";

        try (Connection c = Conexion.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, plantel);
            ps.setString(2, fechaInicio);
            ps.setString(3, fechaFin);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Menu m = new Menu();
                    m.setIdMenu(rs.getInt("idmenu"));
                    m.setTipo(rs.getString("tipo"));
                    m.setFecha(rs.getString("fecha"));
                    m.setPlatoPrincipal(rs.getString("plato_principal"));
                    m.setGuarnicion(rs.getString("guarnicion"));
                    m.setEntrada(rs.getString("entrada"));
                    m.setAcompañamiento(rs.getString("acompañamiento"));
                    m.setBebida(rs.getString("bebida"));
                    m.setPostre(rs.getString("postre"));
                    m.setPlantel(rs.getString("plantel"));

                    // Likes y Dislikes
                    m.setLikes(contarVotos(m.getIdMenu(), "like"));
                    m.setDislikes(contarVotos(m.getIdMenu(), "dislike"));
                    // Voto del usuario actual
                    m.setVotoUsuario(obtenerVotoUsuario(idUsuario, m.getIdMenu()));

                    lista.add(m);
                }
            }
        }
        return lista;
    }

    public void crear(Menu m) throws SQLException {
        String sql = "INSERT INTO tmenu (tipo, fecha, plato_principal, guarnicion, entrada, acompañamiento, bebida, postre, plantel) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection c = Conexion.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, m.getTipo());
            ps.setString(2, m.getFecha());
            ps.setString(3, m.getPlatoPrincipal());
            ps.setString(4, m.getGuarnicion());
            ps.setString(5, m.getEntrada());
            ps.setString(6, m.getAcompañamiento());
            ps.setString(7, m.getBebida());
            ps.setString(8, m.getPostre());
            ps.setString(9, m.getPlantel());

            ps.executeUpdate();
        }
    }

    // BUSCAR MENÚ POR ID
    public Menu encontrarPorId(int idMenu, String plantel) throws SQLException {
        String sql = "SELECT idmenu, tipo, fecha, plato_principal, guarnicion, entrada, acompañamiento, bebida, postre, plantel "
                + "FROM tmenu WHERE idmenu = ? AND plantel = ?";
        try (Connection c = Conexion.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, idMenu);
            ps.setString(2, plantel);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Menu m = new Menu();
                    m.setIdMenu(rs.getInt("idmenu"));
                    m.setTipo(rs.getString("tipo"));
                    m.setFecha(rs.getString("fecha"));
                    m.setPlatoPrincipal(rs.getString("plato_principal"));
                    m.setGuarnicion(rs.getString("guarnicion"));
                    m.setEntrada(rs.getString("entrada"));
                    m.setAcompañamiento(rs.getString("acompañamiento"));
                    m.setBebida(rs.getString("bebida"));
                    m.setPostre(rs.getString("postre"));
                    m.setPlantel(rs.getString("plantel"));
                    return m;
                }
            }
        }
        return null;
    }

    // ACTUALIZAR MENÚ
    public void actualizar(Menu m) throws SQLException {
        String sql = "UPDATE tmenu SET tipo=?, fecha=?, plato_principal=?, guarnicion=?, entrada=?, acompañamiento=?, bebida=?, postre=?, plantel=? "
                + "WHERE idmenu=?";
        try (Connection c = Conexion.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, m.getTipo());
            ps.setString(2, m.getFecha());
            ps.setString(3, m.getPlatoPrincipal());
            ps.setString(4, m.getGuarnicion());
            ps.setString(5, m.getEntrada());
            ps.setString(6, m.getAcompañamiento());
            ps.setString(7, m.getBebida());
            ps.setString(8, m.getPostre());
            ps.setString(9, m.getPlantel());
            ps.setInt(10, m.getIdMenu());

            ps.executeUpdate();
        }
    }

    // ELIMINAR MENÚ
    public void eliminar(int idmenu) throws SQLException {
        String sql = "DELETE FROM tmenu WHERE idmenu = ?";
        try (Connection c = Conexion.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, idmenu);
            ps.executeUpdate();
        }
    }

    private int contarVotos(int idMenu, String tipoVoto) throws SQLException {
        String sql = "SELECT COUNT(*) FROM tvotos WHERE idMenu = ? AND tipoVoto = ?";
        try (Connection con = Conexion.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idMenu);
            ps.setString(2, tipoVoto);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }

    public String obtenerVotoUsuario(int idUsuario, int idMenu) throws SQLException {
        String sql = "SELECT tipoVoto FROM tvotos WHERE idUsuario = ? AND idMenu = ?";
        try (Connection con = Conexion.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idUsuario);
            ps.setInt(2, idMenu);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("tipoVoto");
                }
            }
        }
        return null;
    }

    public void registrarVoto(int idMenu, int idUsuario, String tipoVoto) throws SQLException {
        System.out.println("Votando: idMenu=" + idMenu + ", idUsuario=" + idUsuario + ", tipoVoto=" + tipoVoto);

        String verificarSQL = "SELECT COUNT(*) FROM tvotos WHERE idMenu = ? AND idUsuario = ?";
        String insertarSQL = "INSERT INTO tvotos (idMenu, idUsuario, tipoVoto, fechaVoto) VALUES (?, ?, ?, NOW())";
        String actualizarSQL = "UPDATE tvotos SET tipoVoto = ?, fechaVoto = NOW() WHERE idMenu = ? AND idUsuario = ?";

        try (Connection c = Conexion.getConnection(); PreparedStatement psVerificar = c.prepareStatement(verificarSQL)) {

            psVerificar.setInt(1, idMenu);
            psVerificar.setInt(2, idUsuario);
            try (ResultSet rs = psVerificar.executeQuery()) {
                rs.next();
                int existe = rs.getInt(1);

                if (existe > 0) {
                    // Ya existe voto → actualizar
                    try (PreparedStatement psActualizar = c.prepareStatement(actualizarSQL)) {
                        psActualizar.setString(1, tipoVoto);
                        psActualizar.setInt(2, idMenu);
                        psActualizar.setInt(3, idUsuario);
                        psActualizar.executeUpdate();
                    }
                } else {
                    // No existe → insertar
                    try (PreparedStatement psInsertar = c.prepareStatement(insertarSQL)) {
                        psInsertar.setInt(1, idMenu);
                        psInsertar.setInt(2, idUsuario);
                        psInsertar.setString(3, tipoVoto);
                        psInsertar.executeUpdate();
                    }
                }
            }
        }
    }

}
