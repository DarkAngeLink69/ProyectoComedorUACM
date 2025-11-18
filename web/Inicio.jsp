<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    HttpSession miSesion = request.getSession(false);
    if (miSesion == null || miSesion.getAttribute("idUsuario") == null) {
        response.sendRedirect("Login.jsp?error=Es obligatorio identificarse");
        return;
    }
    String rol = ((String) miSesion.getAttribute("rol"));
%>
<!DOCTYPE html>
<html>
<head>
    <title>Menú Principal</title>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <style type="text/css">
    body, input {
        font-family: Calibri, Arial;
    }

    /* Banner en dos colores como UACM */
    .navbar-custom {
        background: linear-gradient(
            to bottom,
            #78150c 0%,   
            #78150c 90%,  
            #a82d2d 90%,  
            #a82d2d 100%
        );
        border-bottom: none;        
    }

    .navbar-custom .navbar-brand,
    .navbar-custom .nav > li > a {
        color: white;
    }

    .navbar-custom .nav > li > a:hover {
        background-color: #27487D;
        color: white;
    }

    .container {
        margin-top: 30px;
    }
    body {
        padding-top: 100px !important;
    }

    /* Banner con logo y texto centrados */
    .banner-central {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 30px; /* Altura reducida */
        margin-bottom: 20px;
        flex-wrap: wrap;
        text-align: center;
    }

    .banner-central img {
        height: 30px; /* Imagen más pequeña */
        margin-right: 5px;
        margin-bottom: 2px;
    }

    .banner-central span {
        color: white;
        font-weight: bold;
        font-size: 28px; /* Texto más grande */
    }
        .banner-central img {
            height: 50px;
            margin-right: 5px;
            margin-bottom: 5px;
        }
        .banner-central span {
            font-size: 30px;
        }
    
    </style>

    <script type="text/javascript">
        window.history.forward();
        function noBack() {
            window.history.forward();
        }
    </script>
</head>
<body onload="noBack();" onpageshow="if (event.persisted) noBack();" onunload="">
    <nav class="navbar navbar-custom navbar-fixed-top">
        <div class="container">
            <!-- Banner con imagen y texto centrados -->
            <div class="banner-central">
                <img src="img/uacmLogo.png" alt="Logo UACM">
                <span>Universidad Autónoma de la Ciudad de México</span>
            </div>

            <a class="navbar-brand" href="#">Comedor UACM</a>
            <div id="navbar" class="navbar-collapse collapse">
                <ul class="nav navbar-nav">
                    <li><a href="MenuDelDia.jsp">Menú del día</a></li>
                    <li><a href="MenuSemanal.jsp">Menú semanal</a></li>
                    <li><a href="Votaciones.jsp">Votaciones</a></li>
                    <li><a>Plantel: <%= miSesion.getAttribute("plantel") %></a></li>
                </ul>
                <ul class="nav navbar-nav navbar-right">
                    <li>
                        <p class="navbar-text">
                            <a href="CerrarSesion.jsp" style="color:white;">
                                <%= miSesion.getAttribute("nombreCompleto") %> (cerrar sesión)
                            </a>
                        </p>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</body>
</html>