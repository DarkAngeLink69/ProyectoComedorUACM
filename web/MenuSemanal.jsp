<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="controlador.MenuDAO, modelo.Menu, java.util.*" %>
<%
    HttpSession sesion = request.getSession(false);
    if (sesion == null || sesion.getAttribute("idUsuario") == null) {
        response.sendRedirect("Login.jsp?error=Es obligatorio identificarse");
        return;
    }

    String plantel = (String) sesion.getAttribute("plantel");
    String tipoUsuario = (String) sesion.getAttribute("rol");
    int idUsuario = (Integer) sesion.getAttribute("idUsuario");

    String[] dias = {"Lunes", "Martes", "Miércoles", "Jueves", "Viernes"};

    Calendar cal = Calendar.getInstance();
    cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);

    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");

    String fechaInicio = sdf.format(cal.getTime());
    Calendar finSemana = (Calendar) cal.clone();
    finSemana.add(Calendar.DATE, 4);
    String fechaFin = sdf.format(finSemana.getTime());

    MenuDAO dao = new MenuDAO();
    List<Menu> listaCompleta = dao.listarMenusPorRango(idUsuario, plantel, fechaInicio, fechaFin);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menú Semanal - Plantel <%= plantel %></title>
    <link rel="stylesheet" href="css/bootstrap.min.css">

    <style>
       body {
    background:#eef2f7;
    font-family:'Segoe UI',sans-serif;
    margin-top:70px;
}

h3 { color:#27487D; font-weight:600; }

.calendario {
    display:grid;
    grid-template-columns: repeat(5, 1fr);
    gap:25px;
}

.dia {
    background:white;
    padding:22px;
    border-radius:20px;
    box-shadow:0 7px 20px rgba(0,0,0,0.09);
}

.titulo-dia {
    font-weight:bold;
    font-size:18px;
    color:#27487D;
    margin-bottom:15px;
    text-align:center;
}

/* ======================= TARJETAS ======================= */

.card-menu {
    border-radius:18px;
    padding:18px 20px;
    margin-bottom:22px;
    border:1px solid #dce2ea;
    box-shadow:0 4px 12px rgba(0,0,0,0.06);
}

/* DESAYUNO — azul claro suave */
.card-menu.desayuno {
    background:#d9ecff;        /* azul claro */
    border-color:#b6daf9;
}

/* COMIDA — durazno suave */
.card-menu.comida {
    background:#ffe7d9;        /* peach suave */
    border-color:#f7ccb7;
}

.titulo-comida {
    font-weight:600;
    font-size:17px;
    margin-bottom:12px;
    text-align:center;
}

.desayuno .titulo-comida {
    color:#0b4c91;
}

.comida .titulo-comida {
    color:#b2432e;
}

.detalle-item {
    font-size:15px;
    margin-bottom:4px;
}

.btn-sm {
    width:100%;
    margin-top:10px;
}

.btn-outline-primary, .btn-outline-danger {
    border-radius:8px;
    font-weight:500;
}

    </style>
</head>

<body>
    <jsp:include page="Inicio.jsp" />

    <div class="container">
        <h3 class="mb-4">Menú semanal - Plantel <%= plantel %></h3>

        <div class="calendario">
            <%
                for (int i=0; i<5; i++) {
                    String fecha = sdf.format(cal.getTime());

                    Menu desayuno = null;
                    Menu comida = null;

                    for (Menu m : listaCompleta) {
                        if (fecha.equals(m.getFecha())) {
                            if ("Desayuno".equalsIgnoreCase(m.getTipo())) desayuno = m;
                            if ("Comida".equalsIgnoreCase(m.getTipo())) comida = m;
                        }
                    }
            %>

            <div class="dia">
                <div class="titulo-dia">
                    <%= dias[i] %><br>
                    <small style="color:#555;"><%= fecha %></small>
                </div>

                <!-- TARJETA DE DESAYUNO -->
                <div class="card-menu desayuno">
                    <div class="titulo-comida">Desayuno</div>

                    <% if (desayuno != null) { %>
                        <div class="detalle-item"><strong>Plato principal:</strong> <%= desayuno.getPlatoPrincipal() %></div>
                        <div class="detalle-item"><strong>Guarnición:</strong> <%= desayuno.getGuarnicion() %></div>
                        <div class="detalle-item"><strong>Entrada:</strong> <%= desayuno.getEntrada() %></div>
                        <div class="detalle-item"><strong>Acompañamiento:</strong> <%= desayuno.getAcompañamiento() %></div>
                        <div class="detalle-item"><strong>Bebida:</strong> <%= desayuno.getBebida() %></div>
                        <div class="detalle-item"><strong>Postre:</strong> <%= desayuno.getPostre() %></div>

                        <% if ("Administrador".equalsIgnoreCase(tipoUsuario)) { %>
                        <form method="get" action="AgregarMenu.jsp">
                            <input type="hidden" name="id" value="<%= desayuno.getIdMenu() %>">
                            <input type="hidden" name="tipo" value="Desayuno">
                            <input type="hidden" name="accion" value="editar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-warning btn-sm">Editar</button>
                        </form>

                        <form method="post" action="MenuControlador" onsubmit="return confirm('¿Eliminar desayuno del <%= fecha %>?');">
                            <input type="hidden" name="id" value="<%= desayuno.getIdMenu() %>">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-danger btn-sm">Eliminar</button>
                        </form>
                        <% } %>

                    <% } else if ("Administrador".equalsIgnoreCase(tipoUsuario)) { %>
                        <form method="get" action="AgregarMenu.jsp">
                            <input type="hidden" name="fecha" value="<%= fecha %>">
                            <input type="hidden" name="tipo" value="Desayuno">
                            <input type="hidden" name="accion" value="agregar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-outline-primary btn-sm">Agregar desayuno</button>
                        </form>
                    <% } else { %>
                        <em>No disponible</em>
                    <% } %>
                </div>

                <!-- TARJETA DE COMIDA -->
                <div class="card-menu comida">
                    <div class="titulo-comida">Comida</div>

                    <% if (comida != null) { %>
                        <div class="detalle-item"><strong>Plato principal:</strong> <%= comida.getPlatoPrincipal() %></div>
                        <div class="detalle-item"><strong>Guarnición:</strong> <%= comida.getGuarnicion() %></div>
                        <div class="detalle-item"><strong>Entrada:</strong> <%= comida.getEntrada() %></div>
                        <div class="detalle-item"><strong>Acompañamiento:</strong> <%= comida.getAcompañamiento() %></div>
                        <div class="detalle-item"><strong>Bebida:</strong> <%= comida.getBebida() %></div>
                        <div class="detalle-item"><strong>Postre:</strong> <%= comida.getPostre() %></div>

                        <% if ("Administrador".equalsIgnoreCase(tipoUsuario)) { %>
                        <form method="get" action="AgregarMenu.jsp">
                            <input type="hidden" name="id" value="<%= comida.getIdMenu() %>">
                            <input type="hidden" name="tipo" value="Comida">
                            <input type="hidden" name="accion" value="editar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-warning btn-sm">Editar</button>
                        </form>

                        <form method="post" action="MenuControlador" onsubmit="return confirm('¿Eliminar comida del <%= fecha %>?');">
                            <input type="hidden" name="id" value="<%= comida.getIdMenu() %>">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-danger btn-sm">Eliminar</button>
                        </form>
                        <% } %>

                    <% } else if ("Administrador".equalsIgnoreCase(tipoUsuario)) { %>
                        <form method="get" action="AgregarMenu.jsp">
                            <input type="hidden" name="fecha" value="<%= fecha %>">
                            <input type="hidden" name="tipo" value="Comida">
                            <input type="hidden" name="accion" value="agregar">
                            <input type="hidden" name="origen" value="MenuSemanal">
                            <button class="btn btn-outline-danger btn-sm">Agregar comida</button>
                        </form>
                    <% } else { %>
                        <em>No disponible</em>
                    <% } %>
                </div>

            </div>

            <%
                cal.add(Calendar.DATE, 1);
            }
            %>

        </div>
    </div>
</body>
</html>
