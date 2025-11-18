<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="controlador.UsuarioDAO, modelo.Usuario" %>
<%@page import="java.sql.*" %>

<%
    // Recibir datos del formulario
    String nombre = request.getParameter("nombre");
    String contrasena = request.getParameter("contrasena");

    UsuarioDAO dao = new UsuarioDAO();
    Usuario u = null;

    try {
        u = dao.validarLogin(nombre, contrasena);
    } catch (SQLException e) {
        e.printStackTrace();
        response.sendRedirect("index.jsp?error=Error de conexión con la base de datos");
        return;
    }

    if (u != null) {
        // Crear sesión
        session.setAttribute("idUsuario", u.getIdUsuario());
        session.setAttribute("nombreCompleto", u.getNombre() + " " + u.getaPaterno() + " " + u.getaMaterno());
        session.setAttribute("correo", u.getCorreo());
        session.setAttribute("rol", u.getRol());
        session.setAttribute("plantel", u.getPlantel());

        // Redirigir 
        response.sendRedirect("MenuDelDia.jsp");

    } else {
        // Usuario o contraseña incorrectos
        response.sendRedirect("index.jsp?error=Usuario o contraseña incorrectos");
    }
   
out.println("Nombre recibido: " + nombre + "<br>");
out.println("Contraseña recibida: " + contrasena + "<br>");
%>