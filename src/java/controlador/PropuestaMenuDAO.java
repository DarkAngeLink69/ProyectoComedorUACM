package controlador;

import controlador.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.PropuestaMenu;
import modelo.Menu;

public class PropuestaMenuDAO {

    // 🔹 Listar todas las propuestas con total de likes y si el usuario ya votó
    public List<PropuestaMenu> listarPropuestas(int idUsuario, String plantel) {
    List<PropuestaMenu> lista = new ArrayList<>();
    String sql = "SELECT p.idpropuesta, p.tipo, p.fecha_propuesta, "
               + "p.plato_principal, p.guarnicion, p.entrada, p.acompañamiento, "
               + "p.bebida, p.postre, p.likes, p.plantel, "
               + "(SELECT tipo_voto FROM tvoto_propuesta WHERE idusuario = ? AND idpropuesta = p.idpropuesta LIMIT 1) AS voto_usuario "
               + "FROM tpropuesta p "
               + "WHERE p.plantel = ? "
               + "ORDER BY p.fecha_propuesta DESC";

    try (Connection con = Conexion.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, idUsuario);
        ps.setString(2, plantel);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Menu m = new Menu();
                m.setTipo(rs.getString("tipo"));
                m.setPlatoPrincipal(rs.getString("plato_principal"));
                m.setGuarnicion(rs.getString("guarnicion"));
                m.setEntrada(rs.getString("entrada"));
                m.setAcompañamiento(rs.getString("acompañamiento"));
                m.setBebida(rs.getString("bebida"));
                m.setPostre(rs.getString("postre"));
                m.setPlantel(rs.getString("plantel"));
                m.setLikes(rs.getInt("likes"));

                PropuestaMenu p = new PropuestaMenu();
                p.setIdPropuesta(rs.getInt("idpropuesta"));
                p.setFechaPropuesta(rs.getString("fecha_propuesta"));
                p.setMenuPropuesto(m);

                String votoUsuario = rs.getString("voto_usuario");
                p.setYaVotado(votoUsuario != null);

                lista.add(p);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }
    return lista;
}
    // 🔹 Registrar o actualizar voto
    public boolean registrarVoto(int idPropuesta, int idUsuario, String tipoVoto) {
    Connection con = null;
    PreparedStatement psCheck = null;
    PreparedStatement psInsert = null;
    PreparedStatement psUpdate = null;
    ResultSet rs = null;
    boolean exito = false;

    try {
        con = Conexion.getConnection();

        // 1. Verificar si el usuario ya votó esta propuesta
        String sqlCheck = "SELECT * FROM tvoto_propuesta WHERE idpropuesta=? AND idusuario=?";
        psCheck = con.prepareStatement(sqlCheck);
        psCheck.setInt(1, idPropuesta);
        psCheck.setInt(2, idUsuario);
        rs = psCheck.executeQuery();

        if (rs.next()) {
            // Ya votó → no permitir votar de nuevo
            return false;
        }

        // 2. Insertar nuevo voto
        String sqlInsert = "INSERT INTO tvoto_propuesta (idpropuesta, idusuario, tipo_voto, fecha_voto) VALUES (?, ?, ?, NOW())";
        psInsert = con.prepareStatement(sqlInsert);
        psInsert.setInt(1, idPropuesta);
        psInsert.setInt(2, idUsuario);
        psInsert.setString(3, tipoVoto);
        psInsert.executeUpdate();

        // 3. Actualizar likes en tpropuesta
        String sqlUpdate = "UPDATE tpropuesta SET likes = likes + 1 WHERE idpropuesta = ?";
        psUpdate = con.prepareStatement(sqlUpdate);
        psUpdate.setInt(1, idPropuesta);
        psUpdate.executeUpdate();

        exito = true;

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (psCheck != null) psCheck.close(); } catch (Exception e) {}
        try { if (psInsert != null) psInsert.close(); } catch (Exception e) {}
        try { if (psUpdate != null) psUpdate.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }

    return exito;
}


    // 🔹 Insertar nueva propuesta (solo para admin)
    public boolean agregarPropuesta(PropuestaMenu propuesta) {
    boolean exito = false;
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        conn = Conexion.getConnection();

        // 1️⃣ Obtener la última fecha registrada
        String sqlFecha = "SELECT MAX(fecha_propuesta) AS ultima_fecha FROM tpropuesta";
        ps = conn.prepareStatement(sqlFecha);
        rs = ps.executeQuery();

        java.sql.Date ultimaFecha = null;
        if (rs.next()) {
            ultimaFecha = rs.getDate("ultima_fecha");
        }

        java.sql.Date fechaNueva = java.sql.Date.valueOf(propuesta.getFechaPropuesta());

        // 2️⃣ Validar la fecha
        if (ultimaFecha != null) {
            // Si la nueva fecha es diferente y todavía no ha pasado el día, bloquear
            java.util.Date hoy = new java.util.Date();
            if (!fechaNueva.equals(ultimaFecha) && fechaNueva.before(new java.sql.Date(hoy.getTime()))) {
                System.out.println("❌ No se puede agregar propuesta de una fecha anterior a hoy.");
                return false;
            }
            if (!fechaNueva.equals(ultimaFecha) && fechaNueva.before(ultimaFecha)) {
                System.out.println("❌ No se puede agregar una propuesta para una fecha anterior a la última.");
                return false;
            }

            // Solo permitir nueva fecha si ya pasó el día anterior
            if (fechaNueva.after(ultimaFecha)) {
                long diff = fechaNueva.getTime() - ultimaFecha.getTime();
                long dias = diff / (1000 * 60 * 60 * 24);

                if (dias < 1) {
                    System.out.println("❌ Debe pasar al menos un día antes de agregar propuestas para una nueva fecha.");
                    return false;
                }
            }
        }

        // 3️⃣ Insertar la nueva propuesta
        String sqlInsert = "INSERT INTO tpropuesta (tipo, fecha_propuesta, plato_principal, guarnicion, entrada, acompañamiento, bebida, postre, plantel) "
                         + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        ps = conn.prepareStatement(sqlInsert);
        ps.setString(1, propuesta.getMenuPropuesto().getTipo());
        ps.setString(2, propuesta.getFechaPropuesta());
        ps.setString(3, propuesta.getMenuPropuesto().getPlatoPrincipal());
        ps.setString(4, propuesta.getMenuPropuesto().getGuarnicion());
        ps.setString(5, propuesta.getMenuPropuesto().getEntrada());
        ps.setString(6, propuesta.getMenuPropuesto().getAcompañamiento());
        ps.setString(7, propuesta.getMenuPropuesto().getBebida());
        ps.setString(8, propuesta.getMenuPropuesto().getPostre());
        ps.setString(9, propuesta.getMenuPropuesto().getPlantel());

        exito = ps.executeUpdate() > 0;

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
    }

    return exito;
}
    // 🔹 Eliminar propuesta
    public boolean eliminarPropuesta(int idPropuesta) {
        String sql = "DELETE FROM tpropuesta WHERE idpropuesta = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPropuesta);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    public PropuestaMenu obtenerPorId(int idPropuesta) {
    PropuestaMenu propuesta = null;

    String sql = "SELECT * FROM tpropuesta WHERE idpropuesta = ?";

    try (Connection con = Conexion.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, idPropuesta);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {

                Menu m = new Menu();
                m.setTipo(rs.getString("tipo"));
                m.setPlatoPrincipal(rs.getString("plato_principal"));
                m.setGuarnicion(rs.getString("guarnicion"));
                m.setEntrada(rs.getString("entrada"));
                m.setAcompañamiento(rs.getString("acompañamiento"));
                m.setBebida(rs.getString("bebida"));
                m.setPostre(rs.getString("postre"));
                m.setPlantel(rs.getString("plantel"));

                propuesta = new PropuestaMenu();
                propuesta.setIdPropuesta(idPropuesta);
                propuesta.setFechaPropuesta(rs.getString("fecha_propuesta"));
                propuesta.setMenuPropuesto(m);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return propuesta;
}
}
