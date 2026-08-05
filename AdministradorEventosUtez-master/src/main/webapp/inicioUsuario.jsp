<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link href="assets/css/bootstrap.css" rel="stylesheet">
    <link href="assets/css/menus.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/bi/bootstrap-icons.css">
    <title>Inicio</title>
</head>
<body>

<!--Envoltura principal flexible para unir barra y tarjetas horizontalmente -->
<div class="main-wrapper">

    <!-- Contenedor del Menú Lateral -->
    <div class="sidebar d-flex flex-column justify-content-between">
        <!-- Bloque Superior: Logo y Navegación -->
        <div>
            <!-- Logotipo UTEZ -->
            <div class="text-center my-4">
                <img src="assets/img/logoUTEZ.png" alt="Logo UTEZ" class="img-fluid logo-custom">
            </div>
            <!-- Lista de Opciones -->
            <nav class="nav flex-column gap-2">
                <a class="nav-link-custom active-custom" href="inicioUsuario.jsp">
                    <i class="bi bi-house-door fs-5"></i> <span>Inicio</span>
                </a>
                <a class="nav-link-custom" href="eventosUsuario.jsp">
                    <i class="bi bi-calendar-event fs-5"></i> <span>Eventos</span>
                </a>
                <a class="nav-link-custom" href="reservasUsuario.jsp">
                    <i class="bi bi-calendar-check fs-5"></i> <span>Mis Reservas</span>
                </a>
                <a class="nav-link-custom" href="calendario.jsp">
                    <i class="bi bi-calendar3 fs-5"></i> <span>Calendario</span>
                </a>
                <a class="nav-link-custom" href="perfil.jsp">
                    <i class="bi bi-person fs-5"></i> <span>Perfil</span>
                </a>
            </nav>
        </div>

        <!-- Bloque Inferior: Perfil de Usuario y Cierre de Sesión -->
        <div>
            <hr class="t my-4">
            <!-- Detalle del Asistente -->
            <div class="text-center mb-4">
                <img src="tu-avatar-asistente.png" alt="Avatar" class="profile-avatar mb-2">
                <div class="text-muted small">Asistente</div>
                <div class="fw-bold">
                    <!-- Se usa un span plano para que herede las propiedades de texto limpias de tu CSS -->
                    <h2 id="nombre_usuario"></h2>
                </div>
            </div>
            <!-- Botón Cerrar Sesión -->
            <a class="btn-logout w-100 text-center text-decoration-none" href="index.jsp">
                <i class="bi bi-box-arrow-left fs-5"></i> Cerrar sesión
            </a>
        </div>
    </div>

    <!-- Bloque de datos (Contenido Principal de la Página) -->
    <div class="content-container">
        <!-- Encabezado de Bienvenida -->
        <div class="mb-5">
            <h1 style="font-size:32px">¡Hola!</h1>
            <p class="text-muted">Bienvenida al Sistema de Eventos UTEZ</p>
        </div>

        <!-- Sección de Próximos Eventos -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="fw-bold m-0 text-dark" style="font-size: 1.4rem;">Próximos eventos</h4>
            <a href="eventosUsuario.jsp" class="text-dark fw-bold text-decoration-none" style="font-size: 0.95rem;">Ver todos &darr;</a>
        </div>

        <!-- LISTA DE TARJETAS DE EVENTOS -->

        <!-- Tarjeta 1: Partido de Fútbol -->
        <div class="event-card">
            <div class="d-flex align-items-center flex-grow-1">
                <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="event-img">
                <div class="event-info">
                    <h5 class="fw-bold text-dark mb-2" style="font-size: 1.1rem; max-width: 400px; line-height: 1.3;">
                        Transmisión en vivo Partido México vs Sudáfrica
                    </h5>
                    <p class="text-muted m-0 mb-1" style="font-size: 0.95rem;">Ubicación: Auditorio Pacheco</p>
                    <p class="text-muted m-0" style="font-size: 0.95rem;">11 de Junio - 13:00 Hrs.</p>
                </div>
            </div>
            <div>
                <a href="#" class="btn-details">Ver detalles</a>
            </div>
        </div>

        <!-- Tarjeta 2: Concurso Drag -->
        <div class="event-card">
            <div class="d-flex align-items-center flex-grow-1">
                <img src="assets/img/evento_drag.png" alt="Concurso de Drag" class="event-img">
                <div class="event-info">
                    <h5 class="fw-bold text-dark mb-2" style="font-size: 1.1rem; max-width: 400px; line-height: 1.3;">
                        Concurso de Drag UTEZ
                    </h5>
                    <p class="text-muted m-0 mb-1" style="font-size: 0.95rem;">Ubicación: Gimnasio-Auditorio</p>
                    <p class="text-muted m-0" style="font-size: 0.95rem;">25 de Junio - 14:00 Hrs.</p>
                </div>
            </div>
            <div>
                <a href="#" class="btn-details">Ver detalles</a>
            </div>
        </div>

        <!-- Tarjeta 3: Kermés Rodando el Balón -->
        <div class="event-card">
            <div class="d-flex align-items-center flex-grow-1">
                <img src="assets/img/evento_kermes.png" alt="Kermés" class="event-img">
                <div class="event-info">
                    <h5 class="fw-bold text-dark mb-2" style="font-size: 1.1rem; max-width: 500px; line-height: 1.3; text-transform: uppercase;">
                        ¡Inscribe a tu equipo en la kermés rodando el balón!
                    </h5>
                    <p class="text-muted m-0 mb-1" style="font-size: 0.95rem;">Ubicación: Atención al estudiante DOC.1 P.A.</p>
                    <p class="text-muted m-0" style="font-size: 0.95rem;">Registro: del 3 al 5 de junio</p>
                </div>
            </div>
            <div>
                <a href="#" class="btn-details">Ver detalles</a>
            </div>
        </div>
    </div>

</div> <!-- Cierre obligatorio del .main-wrapper -->

<!-- JS e Inyección de datos URL -->
<script>
    const barra_busqueda = window.location.search;
    const parametros = new URLSearchParams(barra_busqueda);
    const apellido = parametros.get("apellidos");
    const nombre = parametros.get("nombre");

    if (nombre || apellido) {
        const nombreCompleto = (nombre ? decodeURIComponent(nombre) : '') + " " + (apellido ? decodeURIComponent(apellido) : '');
        document.getElementById("nombre_usuario").innerText = nombreCompleto.trim();

        const primerNombre = nombre ? decodeURIComponent(nombre).split(" ")[0] : "Jimena";
        document.querySelector(".content-container h1").innerText = "¡Hola, " + primerNombre + "!";
    }
</script>

<!-- CDN de control de Bootstrap 5 completo -->
</body>
</html>
