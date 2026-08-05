<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Eventos Universitarios UTEZ</title>
    <!-- Vinculación del CSS Local -->
    <link rel="stylesheet"  href="assets/css/Estilos.css">
</head>
<body>

<!-- 1. Encabezado / Barra de Navegación -->
<header>
    <div class="header-container">
        <div class="logo-area">
            <img src="assets/img/logoUTEZ.png" width="160px" height="69px">
            <div class="sub-logo-text">
                Universidad Tecnológica<br>Emiliano Zapata Del Estado De Morelos
            </div>
        </div>
        <nav>
            <a href="login.jsp">Eventos</a>
            <a href="login.jsp">Calendario</a>
            <a href="login.jsp">Iniciar sesión</a>
        </nav>
    </div>
</header>


<main class="container">
    <div class="hero-section">
        <!-- Bloque Izquierdo: Textos y Buscador -->
        <div class="hero-content">
            <div class="hero-text">
            <h1>Eventos <br> Universitarios <br> UTEZ</h1>
            <br>
            <br>
            <p>Participa en talleres, actividades deportivas,<br>
            conferencias y eventos culturales.</p>
            <br>
            <br>
        </div>
        </div>

        <!-- Bloque Derecho: Imagen -->
        <div class="hero-image">
            <img src="assets/img/img1.jpeg" alt="Eventos UTEZ" width="600px" height="340px">
        </div>
    </div>
</main>
<div>
</div>
<br>

    <div class="container">
        <h2>Categorías</h2>
        <div class="row">
            <div class="col-4">
                <br>
               <img src="assets/img/img2.jpg" height="100px" width="120px">
            </div>
        </div>
    </div>

<div class="container">
    <br>
    <h2>Proximos eventos destacados</h2>
</div>
</body>
<footer class="pie-pagina" >
    <div class="container">
        <p>Correo electrónico: contacto@utez.edu.mx</p>
        <p>© 2026 Universidad Tecnológica del Estado de Morelos. Todos los derechos reservados.</p>
    </div>
</footer>
</html>