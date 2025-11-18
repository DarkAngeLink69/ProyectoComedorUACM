package modelo;

public class Administrador extends Usuario {
    public Administrador(int idUsuario, String nombre, String aPaterno, String aMaterno, String correo, String contrasenia, String plantel, String rol) {
        super(idUsuario, nombre, aPaterno, aMaterno, correo, contrasenia, plantel, rol);
    }
    
}
