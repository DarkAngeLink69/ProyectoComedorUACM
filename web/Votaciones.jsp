<%@page import="controlador.PropuestaMenuDAO"%>
<%@page import="modelo.PropuestaMenu"%>
<%@page import="modelo.Menu"%>
<%@page import="java.util.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%
    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
    String plantel = (String) session.getAttribute("plantel");
    String tipoUsuario = (String) session.getAttribute("rol"); // "Administrador" o "Estudiante"
    if (idUsuario == null || tipoUsuario == null) {
        out.println("<p style='color:red;'>No has iniciado sesión correctamente.</p>");
        return;
    }

    PropuestaMenuDAO dao = new PropuestaMenuDAO();
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String hoy = sdf.format(new Date());
    String mensaje = null;
    String mensajeError = null;

    // Votar (solo estudiantes)
    String votarIdParam = request.getParameter("votarId");
    if ("Estudiante".equals(tipoUsuario) && votarIdParam != null) {
        int idPropuesta = Integer.parseInt(votarIdParam);
        String tipoVoto = request.getParameter("tipoVoto");
        boolean exito = dao.registrarVoto(idPropuesta, idUsuario, tipoVoto);
        if (exito) {
            mensaje = "Voto registrado correctamente.";
        } else {
            mensajeError = "Ya votaste por esta propuesta.";
        }
    }

    // Eliminar (solo admin)
    String eliminarId = request.getParameter("eliminarId");
    if ("Administrador".equals(tipoUsuario) && eliminarId != null) {
        boolean ok = dao.eliminarPropuesta(Integer.parseInt(eliminarId));
        mensaje = ok ? "Propuesta eliminada." : "Error al eliminar la propuesta.";
    }

    // Listar propuestas
    List propuestas = dao.listarPropuestas(idUsuario, plantel);

    // Separar por tipo
    List desayunos = new ArrayList();
    List comidas = new ArrayList();
    for (int i = 0; i < propuestas.size(); i++) {
        PropuestaMenu p = (PropuestaMenu) propuestas.get(i);
        if ("Desayuno".equalsIgnoreCase(p.getMenuPropuesto().getTipo())) {
            desayunos.add(p);
        } else {
            comidas.add(p);
        }
    }

    // Obtener última fecha para bloquear cambio en nueva propuesta
    String ultimaFecha = null;
    if (propuestas.size() > 0) {
        PropuestaMenu primera = (PropuestaMenu) propuestas.get(0);
        ultimaFecha = primera.getFechaPropuesta(); // la lista ya está ordenada por fecha DESC
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Votaciones</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<jsp:include page="Inicio.jsp" />
<div class="container">
    <h2><%= tipoUsuario.equals("Administrador") ? "Administrar propuestas" : "Vota por tu propuesta favorita" %></h2>

    <% if (mensaje != null) { %>
        <p style="color:green;"><%= mensaje %></p>
    <% } %>
    <% if (mensajeError != null) { %>
        <p style="color:red;"><%= mensajeError %></p>
    <% } %>

    <% if ("Administrador".equals(tipoUsuario)) { %>
        <a href="AgregarPropuesta.jsp<%= ultimaFecha != null ? "?fecha=" + ultimaFecha : "" %>" class="btn btn-success mb-3">
            Agregar propuesta
        </a>
    <% } %>

    <hr>
    <h3>Desayunos</h3>
    <% for (int i = 0; i < desayunos.size(); i++) {
        PropuestaMenu p = (PropuestaMenu) desayunos.get(i);
        Menu m = p.getMenuPropuesto();
    %>
        <form method="post" style="border:1px solid #ccc; padding:10px; margin:10px; border-radius:10px;">
            <h5><%= p.getFechaPropuesta() %></h5>
            <p>
                <b>Plato principal:</b> <%= m.getPlatoPrincipal() %><br>
                <b>Guarnición:</b> <%= m.getGuarnicion() %><br>
                <b>Entrada:</b> <%= m.getEntrada() %><br>
                <b>Acompañamiento:</b> <%= m.getAcompañamiento() %><br>
                <b>Bebida:</b> <%= m.getBebida() %><br>
                <b>Postre:</b> <%= m.getPostre() %><br>
                <b>Likes:</b> <%= m.getLikes() %>
            </p>
            <% if ("Administrador".equals(tipoUsuario)) { %>
                <button type="submit" name="eliminarId" value="<%= p.getIdPropuesta() %>" class="btn btn-danger btn-sm" onclick="return confirm('¿Eliminar esta propuesta?');">Eliminar</button>
                <a href="AgregarPropuesta.jsp?idPropuesta=<%= p.getIdPropuesta() %>" class="btn btn-primary btn-sm">Editar</a>
            <% } else { %>
                <% if (!p.isYaVotado()) { %>
                    <input type="hidden" name="votarId" value="<%= p.getIdPropuesta() %>">
                    <input type="hidden" name="tipoVoto" value="like">
                    <button type="submit" class="btn btn-success btn-sm">Me gusta</button>
                <% } else { %>
                    <em style="color:green;">Ya votaste</em>
                <% } %>
            <% } %>
        </form>
    <% } %>

    <h3>Comidas</h3>
    <% for (int i = 0; i < comidas.size(); i++) {
        PropuestaMenu p = (PropuestaMenu) comidas.get(i);
        Menu m = p.getMenuPropuesto();
    %>
        <form method="post" style="border:1px solid #ccc; padding:10px; margin:10px; border-radius:10px;">
            <h5><%= p.getFechaPropuesta() %></h5>
            <p>
                <b>Plato principal:</b> <%= m.getPlatoPrincipal() %><br>
                <b>Guarnición:</b> <%= m.getGuarnicion() %><br>
                <b>Entrada:</b> <%= m.getEntrada() %><br>
                <b>Acompañamiento:</b> <%= m.getAcompañamiento() %><br>
                <b>Bebida:</b> <%= m.getBebida() %><br>
                <b>Postre:</b> <%= m.getPostre() %><br>
                <b>Likes:</b> <%= m.getLikes() %>
            </p>
            <% if ("Administrador".equals(tipoUsuario)) { %>
                <button type="submit" name="eliminarId" value="<%= p.getIdPropuesta() %>" class="btn btn-danger btn-sm" onclick="return confirm('¿Eliminar esta propuesta?');">Eliminar</button>
                <a href="AgregarPropuesta.jsp?idPropuesta=<%= p.getIdPropuesta() %>" class="btn btn-primary btn-sm">Editar</a>
            <% } else { %>
                <% if (!p.isYaVotado()) { %>
                    <input type="hidden" name="votarId" value="<%= p.getIdPropuesta() %>">
                    <input type="hidden" name="tipoVoto" value="like">
                    <button type="submit" class="btn btn-success btn-sm">Me gusta</button>
                <% } else { %>
                    <em style="color:green;">Ya votaste</em>
                <% } %>
            <% } %>
        </form>
    <% } %>
</div>
</body>
</html>
