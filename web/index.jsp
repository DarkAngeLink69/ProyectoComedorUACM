<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Comedor UACM</title>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="css/bootstrap.min.css">

    <style>
        /* ==========================================================
           BANNER UACM FIJO ARRIBA
        ========================================================== */
        .banner-uacm {
            background: #511b27;
            border-bottom: 6px solid #a82d2d;
            height: 85px;
            width: 100%;
            color: white;
            text-align: center;

            position: fixed;    
            top: 0;
            left: 0;
            right: 0;
            z-index: 999;       

            line-height: 85px;
        }
        .banner-center {
            display: inline-block;
            vertical-align: middle;
            line-height: normal;
        }
        .banner-logo {
            height: 58px;
            vertical-align: middle;
            margin-right: 12px;
        }
        .banner-title {
            font-size: 28px;
            font-weight: bold;
            vertical-align: middle;
        }

        .main-container {
            margin-top: 110px;
            padding-bottom: 160px;
        }

        /* AVISO */
        .aviso {
            margin-top: 70px;
            font-size: 20px;
            color: #7b1e2b;
            text-align: center;
            font-weight: bold;
        }
        .aviso-texto {
            margin-top: 15px;
            text-align: center;
            font-size: 15px;
            width: 65%;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.45;
        }

        /* FOOTER FIJO */
        .footer-wrapper {
            position: fixed;
            left: 0;
            right: 0;
            bottom: 0;
            background: white;
        }
        .footer-line {
            height: 3px;
            background: #000;
        }
        .pie {
            text-align: center;
            font-size: 12px;
            color: #444;
            padding: 8px 0 18px 0;
        }

        .login-card {
            margin-top: 40px;
        }
    </style>
</head>

<body>

    <!-- =============== BANNER FIJO =============== -->
    <div class="banner-uacm">
        <div class="banner-center">
            <img src="img/uacmLogo.png" class="banner-logo" alt="Logo UACM">
            <span class="banner-title">Universidad Autónoma de la Ciudad de México</span>
        </div>
    </div>

    <!-- =============== CONTENIDO =============== -->
    <div class="container-fluid main-container">
        <div class="row">
            <div class="col-sm-4 col-sm-offset-4 login-card">

                <h2><center>Comedor UACM</center></h2>
                <hr>

                <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger">
                    <strong>Error!</strong> <%= request.getParameter("error") %>
                </div>
                <% } %>

                <form action="CheckLogin.jsp" method="post">
                    <h4><center>Inicio de sesión</center></h4>

                    <div class="form-group">
                        <input type="text" class="form-control" name="nombre"
                               placeholder="Nombre de usuario" required>
                    </div>

                    <div class="form-group">
                        <input type="password" class="form-control" name="contrasena"
                               placeholder="Contraseña" required>
                    </div>

                    <h5>
                        ¿No tienes una cuenta?
                        <a href="crearUsuario.jsp">Crear una cuenta</a>
                    </h5>

                    <div class="form-group">
                        <button class="btn btn-lg btn-block"
                                style="background-color:#27487D; color:white"
                                type="submit">
                            Iniciar sesión
                        </button>
                    </div>
                </form>

            </div>
        </div>

        <!-- AVISO IMPORTANTE -->
        <div class="aviso">Aviso importante</div>
        <div class="aviso-texto">
            La contraseña para el acceso a su cuenta institucional es personal e intransferible,
            no debe compartirla con nadie, ni siquiera con el personal de la Coordinación
            de Informática y Telecomunicaciones. Es responsabilidad de cada usuario el manejo de la cuenta.
        </div>
    </div>

    <!-- =============== FOOTER FIJO =============== -->
    <div class="footer-wrapper">
        <div class="footer-line"></div>
        <div class="pie">
            Coordinación de Informática y Telecomunicaciones<br>
            Ingeniería y Desarrollo de Sistemas — 2025
        </div>
    </div>

</body>
</html>
