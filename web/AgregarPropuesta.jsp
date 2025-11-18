<%@page import="controlador.PropuestaMenuDAO"%>
<%@page import="modelo.PropuestaMenu"%>
<%@page import="modelo.Menu"%>
<%@page import="java.util.*"%>
<%@page import="java.text.SimpleDateFormat"%>
<%
    String idParam = request.getParameter("idPropuesta");
    boolean esEditar = (idParam != null);
    PropuestaMenuDAO dao = new PropuestaMenuDAO();
    PropuestaMenu propuesta = null;
    if (esEditar) {
        propuesta = dao.obtenerPorId(Integer.parseInt(idParam));
    }

    // Obtener la última fecha para bloquear al agregar
    List todasPropuestas = dao.listarPropuestas(0, (String) session.getAttribute("plantel"));
    String ultimaFecha = null;
    if (!todasPropuestas.isEmpty()) {
        PropuestaMenu primera = (PropuestaMenu) todasPropuestas.get(0); // lista ordenada DESC
        ultimaFecha = primera.getFechaPropuesta();
    }

    // Guardar datos al enviar formulario
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String fecha = request.getParameter("fecha");
        String tipo = request.getParameter("tipo");
        String platoPrincipal = request.getParameter("platoPrincipal");
        String guarnicion = request.getParameter("guarnicion");
        String entrada = request.getParameter("entrada");
        String acompanamiento = request.getParameter("acompanamiento");
        String bebida = request.getParameter("bebida");
        String postre = request.getParameter("postre");
        String plantel = (String) session.getAttribute("plantel");

        Menu m = new Menu();
        m.setTipo(tipo);
        m.setPlatoPrincipal(platoPrincipal);
        m.setGuarnicion(guarnicion);
        m.setEntrada(entrada);
        m.setAcompañamiento(acompanamiento);
        m.setBebida(bebida);
        m.setPostre(postre);
        m.setPlantel(plantel);

        PropuestaMenu nueva = new PropuestaMenu();
        nueva.setMenuPropuesto(m);

        // Si es edición, mantener la fecha original
        if (esEditar) {
            nueva.setIdPropuesta(Integer.parseInt(idParam));
            nueva.setFechaPropuesta(propuesta.getFechaPropuesta()); // fecha bloqueada
            dao.eliminarPropuesta(nueva.getIdPropuesta()); // o método actualizar si quieres
        } else {
            nueva.setFechaPropuesta(ultimaFecha != null ? ultimaFecha : fecha); // nueva propuesta usa última fecha si existe
        }

        boolean ok = dao.agregarPropuesta(nueva);
        response.sendRedirect("Votaciones.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= esEditar ? "Editar propuesta" : "Agregar propuesta" %></title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<jsp:include page="Inicio.jsp" />
<div class="container">
    <h2><%= esEditar ? "Editar propuesta" : "Agregar propuesta" %></h2>
    <form method="post">
        <label>Fecha:</label>
        <input type="date" name="fecha" class="form-control"
               value="<%= esEditar ? propuesta.getFechaPropuesta() : (ultimaFecha != null ? ultimaFecha : "") %>"
               <%= esEditar ? "readonly" : "" %>>
        <label>Tipo:</label>
        <select name="tipo" class="form-control">
            <option value="Desayuno" <%= esEditar && propuesta.getMenuPropuesto().getTipo().equals("Desayuno") ? "selected" : "" %>>Desayuno</option>
            <option value="Comida" <%= esEditar && propuesta.getMenuPropuesto().getTipo().equals("Comida") ? "selected" : "" %>>Comida</option>
        </select>
        <label>Plato principal:</label>
        <input type="text" name="platoPrincipal" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getPlatoPrincipal() : "" %>" required>
        <label>Guarnición:</label>
        <input type="text" name="guarnicion" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getGuarnicion() : "" %>">
        <label>Entrada:</label>
        <input type="text" name="entrada" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getEntrada() : "" %>">
        <label>Acompañamiento:</label>
        <input type="text" name="acompanamiento" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getAcompañamiento() : "" %>">
        <label>Bebida:</label>
        <input type="text" name="bebida" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getBebida() : "" %>">
        <label>Postre:</label>
        <input type="text" name="postre" class="form-control" value="<%= esEditar ? propuesta.getMenuPropuesto().getPostre() : "" %>">
        <br>
        <button type="submit" class="btn btn-success"><%= esEditar ? "Actualizar" : "Agregar" %></button>
        <a href="Votaciones.jsp" class="btn btn-secondary">Cancelar</a>
    </form>
</div>
</body>
</html>