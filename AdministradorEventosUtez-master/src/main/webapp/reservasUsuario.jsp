<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link href="assets/css/bootstrap.css" rel="stylesheet">
    <link href="assets/css/menus.css" rel="stylesheet">
    <link href="assets/css/reservas.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/bi/bootstrap-icons.css">
    <title>Eventos</title>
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
                <a class="nav-link-custom " href="inicioUsuario.jsp">
                    <i class="bi bi-house-door fs-5"></i> <span>Inicio</span>
                </a>
                <a class="nav-link-custom" href="eventosUsuario.jsp">
                    <i class="bi bi-calendar-event fs-5"></i> <span>Eventos</span>
                </a>
                <a class="nav-link-custom   active-custom" href="reservasUsuario.jsp">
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
    <div class="content-container">
        <!-- Encabezado superior y Barra de búsqueda alineada -->
        <div class="d-flex justify-content-between align-items-start mb-4">
            <div>
                <h1 class="fw-bold text-dark m-0" style="font-size: 2.2rem; letter-spacing: -0.5px;">Mis Reservas</h1>
                <p class="text-muted m-0 mt-1" style="font-size: 1.05rem;">Consulta y administra tus reservas</p>
            </div>
            <!-- Buscador -->
            <div class="search-wrapper">
                <i class="bi bi-search search-icon"></i>
                <input type="text" class="form-control search-input" placeholder="Buscar reservas...">
            </div>
        </div>

        <!-- Pestañas de Navegación superior (Todos, Pasados, Cancelados) -->
        <div class="tabs-container mb-4">
            <a href="#" class="tab-link active">Todos</a>
            <a href="#" class="tab-link">Pasados</a>
            <a href="#" class="tab-link">Cancelados</a>
        </div>

        <!-- LISTA DE TARJETAS DE RESERVAS -->
        <div class="reservations-list">

            <!-- Tarjeta 1: Concurso Drag -->
            <div class="reservation-card">
                <img src="assets/img/evento_drag.png" alt="Concurso Drag" class="reservation-img">
                <div class="reservation-body">
                    <div class="reservation-details">
                        <h5 class="fw-bold text-dark mb-2">Concurso de DRAG</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Gimnasio - Auditorio</p>
                        <p class="text-muted m-0">25 de Junio - 14:00 Hrs.</p>
                    </div>
                    <div class="reservation-status-actions">
                        <span class="badge-status-confirmed">Confirmada</span>
                        <button class="btn-cancel-reservation">Cancelar reserva</button>
                    </div>
                </div>
            </div>

            <!-- Tarjeta 2: Partido Fútbol -->
            <div class="reservation-card">
                <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="reservation-img">
                <div class="reservation-body">
                    <div class="reservation-details">
                        <h5 class="fw-bold text-dark mb-2">Transmisión en vivo Partido México vs Sudáfrica</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Auditorio Pacheco</p>
                        <p class="text-muted m-0">11 de Junio - 13:00 Hrs.</p>
                    </div>
                    <div class="reservation-status-actions">
                        <span class="badge-status-confirmed">Confirmada</span>
                        <button class="btn-cancel-reservation">Cancelar reserva</button>
                    </div>
                </div>
            </div>

            <!-- Tarjeta 3: Partido Fútbol Duplicado -->
            <div class="reservation-card">
                <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="reservation-img">
                <div class="reservation-body">
                    <div class="reservation-details">
                        <h5 class="fw-bold text-dark mb-2">Transmisión en vivo Partido México vs Sudáfrica</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Auditorio Pacheco</p>
                        <p class="text-muted m-0">11 de Junio - 13:00 Hrs.</p>
                    </div>
                    <div class="reservation-status-actions">
                        <span class="badge-status-confirmed">Confirmada</span>
                        <button class="btn-cancel-reservation">Cancelar reserva</button>
                    </div>
                </div>
            </div>

        </div>

        <!-- Paginación Inferior -->
        <nav class="mt-5 d-flex justify-content-center">
            <ul class="pagination pagination-custom">
                <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a></li>
                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#">3</a></li>
                <li class="page-item"><a class="page-link" href="#">4</a></li>
                <li class="page-item"><a class="page-link" href="#">5</a></li>
                <li class="page-item"><a class="page-link" href="#">6</a></li>
                <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a></li>
            </ul>
        </nav>

    </div>
</div>

<!-- Scripts de control -->
<script src="https://jsdelivr.net"></script>
<script>
    const barra_busqueda = window.location.search;
    const parametros = new URLSearchParams(barra_busqueda);
    const apellido = parametros.get("apellidos");
    const nombre = parametros.get("nombre");

    if (nombre || apellido) {
        const nombreCompleto = (nombre ? decodeURIComponent(nombre) : '') + " " + (apellido ? decodeURIComponent(apellido) : '');
        document.getElementById("nombre_usuario").innerText = nombreCompleto.trim();
    }
</script>
</body>
</html>
