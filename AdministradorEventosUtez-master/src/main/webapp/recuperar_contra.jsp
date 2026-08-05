<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Recuperación de Contraseña</title>
    <link rel="stylesheet" href="assets/css/bootstrap.css">
    <link href="assets/css/menu.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/bi/bootstrap-icons.css">
    <style>
        body { background-color: #ffffff; }
    </style>
</head>
<body>
<div class="login-wrapper">

    <!-- Panel Lateral Izquierdo (Mantiene tu CSS de .sidebar-azul) -->
    <div class="sidebar-azul">
        <div class="sidebar-content">
            <div class="icono-contenedor">
                <!-- Tu imagen acomodada para que use las clases del círculo perfecto -->
                <img src="assets/img/recuperar_contra.png" alt="Icono UTEZ">
            </div>
            <br>
            <p><b>Recupera el acceso a tu<br> cuenta de forma segura.</b></p>
        </div>
    </div>


    <div class="form-container">

        <!-- Logotipo UTEZ -->
        <div>
            <img src="assets/img/logoUtez.png" width="130px" height="auto" style="margin-bottom: 20px;">
        </div>

        <!-- Títulos -->
        <h2 class="fw-bold" style="font-size: 1.8rem; margin-bottom: 8px;">Recuperar contraseña</h2>
        <p style="color: #555555; margin-bottom: 30px;">Ingresa tu correo y te enviaremos un correo para restablecer la contraseña</p>


        <form action="RecuperarPasswordServlet" method="POST">
            <div class="mb-3">
                <label for="txtCorreo" class="form-label"><b>Correo electrónico: *</b></label>
                <input type="email" class="form-control" id="txtCorreo" name="correo_recuperacion" placeholder="Ej: jimena.33.bautista@gmail.com" required>
            </div>

            <button type="submit" class="btn">Enviar correo</button>
        </form>


        <div style="width: 563px; text-align: center; margin-top: 45px;">
            <a href="login.jsp" class="contra">
                <i class="bi bi-arrow-left"></i> Volver al inicio de sesión
            </a>
        </div>

    </div>
</div>

<!-- JS de Bootstrap 5 -->
<script src="assets/js/bootstrap.js"></script>
</body>
</html>
