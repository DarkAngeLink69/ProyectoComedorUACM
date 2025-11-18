package controlador;

import java.sql.*;
import modelo.Usuario;
import controlador.Conexion;

public class UsuarioDAO {

    public Usuario validarLogin(String nombre, String contrasena) throws SQLException {
        String sql = "SELECT idusuario, nombre, apaterno, amaterno, correo, plantel, rol "
                   + "FROM usuarios WHERE nombre = ? AND contrasena = ? ";

        try (Connection c = Conexion.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setString(2, contrasena);
            System.out.println("Ejecutando consulta con nombre=" + nombre + " y contrasena=" + contrasena);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Usuario u = new Usuario();
                    u.setIdUsuario(rs.getInt("idusuario"));
                    u.setNombre(rs.getString("nombre"));
                    u.setaPaterno(rs.getString("apaterno"));
                    u.setaMaterno(rs.getString("amaterno"));
                    u.setCorreo(rs.getString("correo"));
                    u.setPlantel(rs.getString("plantel"));
                    u.setRol(rs.getString("rol"));
                    return u;
                }
            }
        }
        return null; // No encontrado
    }
}
