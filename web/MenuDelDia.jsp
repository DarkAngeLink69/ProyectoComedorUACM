<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%@ page import="controlador.MenuDAO, modelo.Menu, java.util.*" %>

<%
    HttpSession miSesion = request.getSession(false);
    if (miSesion == null || miSesion.getAttribute("idUsuario") == null) {
        response.sendRedirect("Login.jsp?error=Es obligatorio identificarse");
        return;
    }
    int idUsuario = ((Integer) miSesion.getAttribute("idUsuario"));
    String rol = ((String) miSesion.getAttribute("rol"));
    String plantel = ((String) miSesion.getAttribute("plantel"));
    String fechaActual = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new Date());
    String tipoSiguiente = null;
    boolean hayDesayuno = false;
    boolean hayComida = false;

    MenuDAO dao = new MenuDAO();
    List<Menu> lista = dao.listarMenus(idUsuario, plantel, null);

    for (Menu m : lista) {
        if ("Desayuno".equalsIgnoreCase(m.getTipo())) {
            hayDesayuno = true;
        } else if ("Comida".equalsIgnoreCase(m.getTipo())) {
            hayComida = true;
        }
    }

    // Si falta uno, define cuál es el siguiente tipo
    if (!hayDesayuno) {
        tipoSiguiente = "Desayuno";
    } else if (!hayComida) {
        tipoSiguiente = "Comida";
    }

%>
<!DOCTYPE html>
<html>
    <head>
        <title>Menú del Día - Plantel <%= plantel%></title>
        <link rel="stylesheet" href="css/bootstrap.min.css">
        <style>
            body {
                background-color: #f4f6fa;
                font-family: 'Segoe UI', sans-serif;
                padding-top: 70px;
            }
            .card {
                border-radius: 20px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.07);
            }
            .card-header {
                font-size: 1.8rem;
                padding: 20px;
                border-radius: 20px 20px 0 0;
            }
            .card-body {
                padding: 30px;
                background-color: #fdfdfd;
                font-size: 1.3rem;
            }
            .content-list p {
                margin-bottom: 10px;
            }
            .btn-lg {
                font-size: 1.2rem;
                margin: 5px;
            }
            .titulo-seccion {
                color: #2c3e50;
                font-weight: 700;
            }
            .btn-agregar {
                font-weight: bold;
            }
            .fecha-label {
                font-size: 1rem;
                color: #6c757d;
            }
            .texto-voto {
                font-size: 1rem;
                margin-top: 10px;
            }
        </style>
    </head>
    <body>
        <jsp:include page="Inicio.jsp" />
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="titulo-seccion">🍽️ Menú del Día - Plantel <%= plantel%></h2>
                <% if ("Administrador".equalsIgnoreCase(rol)) {%>
                <form method="post" action="AgregarMenu.jsp" class="mb-0">
                    <input type="hidden" name="origen" value="MenuDelDia">
                    <input type="hidden" name="fecha" value="<%= fechaActual%>">
                    <% if (tipoSiguiente != null) {%>
                    <input type="hidden" name="tipo" value="<%= tipoSiguiente%>">
                    <% }%>
                    <button type="submit" class="btn btn-success btn-agregar" <%= (hayDesayuno && hayComida) ? "disabled" : ""%>>
                        ➕ Agregar menú
                    </button>
                </form>
                <% } %>
            </div>

            <% if (lista.isEmpty()) { %>
            <div class="alert alert-info">No hay menús registrados para hoy.</div>
            <% } %>
            <% for (Menu menu : lista) {
                    String claseTipo = "bg-primary text-white";
                    String icono = "☀️";
                    if ("Comida".equalsIgnoreCase(menu.getTipo())) {
                        claseTipo = "bg-warning text-dark";
                        icono = "🍽️";
                    }
            %>
            <div class="card mb-4">
                <div class="card-header <%= claseTipo%>">
                    <strong><%= icono%> <%= menu.getTipo().toUpperCase()%></strong>
                </div>
                <div class="card-body">
                    <p class="fecha-label text-end">📅 <strong>Fecha:</strong> <%= menu.getFecha()%></p>
                    <div class="content-list">
                        <p><strong>🍛 Plato principal:</strong> <%= menu.getPlatoPrincipal()%></p>
                        <p><strong>🥗 Guarnición:</strong> <%= menu.getGuarnicion()%></p>
                        <p><strong>🥣 Entrada:</strong> <%= menu.getEntrada()%></p>
                        <p><strong>🧀 Acompañamiento:</strong> <%= menu.getAcompañamiento()%></p>
                        <p><strong>🧃 Bebida:</strong> <%= menu.getBebida()%></p>
                        <p><strong>🍰 Postre:</strong> <%= menu.getPostre()%></p>
                    </div>
                    <p class="mt-3">👍 <strong>Likes:</strong> <%= menu.getLikes()%> &nbsp;&nbsp; 👎 <strong>Dislikes:</strong> <%= menu.getDislikes()%></p>

                    <div class="text-end mt-4">
                        <% if ("Administrador".equalsIgnoreCase(rol)) {%>
                        <form method="post" action="MenuControlador" style="display:inline;">
                            <input type="hidden" name="id" value="<%= menu.getIdMenu()%>">
                            <input type="hidden" name="fecha" value="<%= menu.getFecha()%>">
                            <input type="hidden" name="tipo" value="<%= menu.getTipo()%>">
                            <input type="hidden" name="plantel" value="<%= plantel%>">
                            <input type="hidden" name="origen" value="MenuDelDia">
                            <button type="submit" name="accion" value="eliminar" class="btn btn-outline-danger btn-lg"
                                    onclick="return confirm('¿Eliminar este menú?');">
                                🗑️ Eliminar
                            </button>
                        </form>
                        <% } else {%>
                        <form method="post" action="MenuControlador" style="display:inline;">
                            <input type="hidden" name="id" value="<%= menu.getIdMenu()%>">
                            <button type="submit" name="accion" value="like" class="btn btn-outline-success btn-lg"
                                    <%= "like".equalsIgnoreCase(menu.getVotoUsuario()) ? "disabled" : ""%>>
                                👍 Me gusta
                            </button>
                            <button type="submit" name="accion" value="dislike" class="btn btn-outline-danger btn-lg"
                                    <%= "dislike".equalsIgnoreCase(menu.getVotoUsuario()) ? "disabled" : ""%>>
                                👎 No me gusta
                            </button>
                        </form>
                        <% if (menu.getVotoUsuario() != null) {%>
                        <p class="texto-voto text-info">Tu voto actual: <strong><%= menu.getVotoUsuario().toUpperCase()%></strong></p>
                        <% } %>
                        <% } %>
                    </div>
                </div>
            </div>
            <% }%>
        </div>
    </body>
</html>
