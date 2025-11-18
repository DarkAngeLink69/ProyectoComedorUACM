<%@ page import="controlador.MenuDAO, modelo.Menu" %> 
<%@ page import="java.time.LocalDate" %>
<%@ page session="true" %>
<%!
    public String escapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>
<%
    HttpSession sesion = request.getSession(false);
    if (sesion == null || sesion.getAttribute("idUsuario") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String plantel = (String) sesion.getAttribute("plantel");
    String idParam = request.getParameter("id");
    String fechaParametro = request.getParameter("fecha");
    String tipoParametro = request.getParameter("tipo");
    String origen = request.getParameter("origen");

    // Definir página de retorno
    String origenURL = "MenuDelDia.jsp";
    if ("MenuSemanal".equalsIgnoreCase(origen)) {
        origenURL = "MenuSemanal.jsp";
    }

    Menu menu = null;
    boolean esEdicion = false;

    try {
        MenuDAO dao = new MenuDAO();

        if (idParam != null && !idParam.trim().isEmpty()) {
            esEdicion = true;
            int id = Integer.parseInt(idParam);
            menu = dao.encontrarPorId(id, plantel);
        }

        if (menu == null) {
            menu = new Menu();
            menu.setFecha((fechaParametro != null && !fechaParametro.trim().isEmpty())
                            ? fechaParametro
                            : LocalDate.now().toString());
            menu.setTipo((tipoParametro != null && !tipoParametro.trim().isEmpty())
                            ? tipoParametro
                            : "");
            menu.setPlatoPrincipal("");
            menu.setGuarnicion("");
            menu.setEntrada("");
            menu.setAcompañamiento("");
            menu.setBebida("");
            menu.setPostre("");
        }

    } catch (Exception e) {
        e.printStackTrace();
        menu = new Menu();
    }

    boolean bloquearFecha = esEdicion || (fechaParametro != null && !fechaParametro.trim().isEmpty());
    boolean bloquearTipo = esEdicion || (tipoParametro != null && !tipoParametro.trim().isEmpty());
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title><%= esEdicion ? "Editar Menú" : "Agregar Menú"%></title>
    <link rel="stylesheet" href="css/bootstrap.min.css"/>
    <style>
        
   /* =========================== CONTENEDOR PRINCIPAL =========================== */
    .main-content {
        margin-top: 10px;
        margin-bottom: 60px;
    }

    /* =========================== TARJETA =========================== */
    .card-custom {
        background: white;
        border-radius: 15px;
        padding: 25px 35px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.18);
        border: 1px solid #ddd;
    }

    .card-custom h2 {
        color: #511b27;
        font-weight: bold;
        margin-bottom: 15px;
        text-align: center;
    }

    label {
        font-weight: bold;
        color: #4c4c4c;
    }

    input, select {
        border-radius: 8px !important;
    }

    /* =========================== BOTONES =========================== */
    .btn-save {
        background-color: #27487D;
        color: white;
        border-radius: 10px;
        font-size: 17px;
        padding: 10px;
        width: 100%;
    }

    .btn-cancel {
        border-radius: 10px;
        width: 100%;
        font-size: 16px;
        padding: 10px;
    }

    .btn-save:hover {
        background-color: #1e3760;
    }

</style>

</head>
<body>

<%@ include file="Inicio.jsp" %>

<div class="container main-content">
    <div class="col-md-8 col-md-offset-2">

        <div class="card-custom">

            <h2><%= esEdicion ? "Editar Menú" : "Agregar Menú" %></h2>

            <% String error = request.getParameter("error"); 
               if (error != null && !error.isEmpty()) { %>
                <div class="alert alert-danger"><%= escapeHtml(error) %></div>
            <% } %>

            <form method="post" action="MenuControlador" accept-charset="UTF-8">

                <input type="hidden" name="origen" value="<%= escapeHtml(origen) %>">

                <div class="form-group">
                    <label>Fecha:</label>
                    <input type="date" name="fecha" class="form-control" required
                           value="<%= escapeHtml(menu.getFecha()) %>"
                           <%= bloquearFecha ? "readonly" : "" %> >
                </div>

                <div class="form-group">
                    <label>Tipo:</label>
                    <select name="tipo" class="form-control" required <%= bloquearTipo ? "disabled" : "" %>>
                        <option value="">-- Selecciona --</option>
                        <option value="Desayuno" <%= "Desayuno".equals(menu.getTipo()) ? "selected" : "" %>>Desayuno</option>
                        <option value="Comida" <%= "Comida".equals(menu.getTipo()) ? "selected" : "" %>>Comida</option>
                    </select>
                    <% if (bloquearTipo) { %>
                        <input type="hidden" name="tipo" value="<%= escapeHtml(menu.getTipo()) %>">
                    <% } %>
                </div>

                <!-- CAMPOS DEL MENÚ -->
                <div class="form-group">
                    <label>Plato principal:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="plato_principal" value="<%= escapeHtml(menu.getPlatoPrincipal()) %>">
                </div>

                <div class="form-group">
                    <label>Guarnición:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="guarnicion" value="<%= escapeHtml(menu.getGuarnicion()) %>">
                </div>

                <div class="form-group">
                    <label>Entrada:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="entrada" value="<%= escapeHtml(menu.getEntrada()) %>">
                </div>

                <div class="form-group">
                    <label>Acompañamiento:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="acompañamiento" value="<%= escapeHtml(menu.getAcompañamiento()) %>">
                </div>

                <div class="form-group">
                    <label>Bebida:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="bebida" value="<%= escapeHtml(menu.getBebida()) %>">
                </div>

                <div class="form-group">
                    <label>Postre:</label>
                    <input type="text" class="form-control" maxlength="255" required
                           name="postre" value="<%= escapeHtml(menu.getPostre()) %>">
                </div>

                <input type="hidden" name="plantel" value="<%= escapeHtml(plantel) %>">

                <% if (esEdicion) { %>
                    <input type="hidden" name="id" value="<%= escapeHtml(idParam) %>">
                <% } %>

                <div class="row" style="margin-top:25px;">
                    <div class="col-sm-6">
                        <button class="btn btn-save" type="submit"
                                name="accion" value="<%= esEdicion ? "editar" : "agregar" %>">
                            <%= esEdicion ? "Guardar cambios" : "Agregar menú" %>
                        </button>
                    </div>

                    <div class="col-sm-6">
                        <button type="button" class="btn btn-cancel btn-default"
                                onclick="window.location.href='<%= request.getContextPath() + "/" + origenURL %>';">
                            Cancelar
                        </button>
                    </div>
                </div>

            </form>

        </div>

    </div>
</div>

</body>
</html>
