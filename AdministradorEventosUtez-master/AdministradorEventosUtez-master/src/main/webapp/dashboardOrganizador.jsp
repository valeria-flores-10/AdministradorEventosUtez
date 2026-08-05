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
                    <i class="bi bi-house-door fs-5"></i> <span>Dashboard</span>
                </a>
                <a class="nav-link-custom" href="eventosUsuario.jsp">
                    <i class="bi bi-calendar-event fs-5"></i> <span>Eventos Publicados</span>
                </a>
                <a class="nav-link-custom" href="reservasUsuario.jsp">
                    <i class="bi bi-calendar-check fs-5"></i> <span>Crear Evento</span>
                </a>
                <a class="nav-link-custom" href="calendario.jsp">
                    <i class="bi bi-calendar3 fs-5"></i> <span>Reservas</span>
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
                <div class="text-muted small">Organizador</div>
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

        <style>
            /* Estilos personalizados para replicar la imagen exactamente */
            :root {
                --bs-body-font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
            }

            body {
                background-color: #f8f9fa; /* Fondo gris muy suave para que resalten las tarjetas */
                padding-top: 50px;
            }

            .stat-card {
                border: 1px solid #d1d5db; /* Borde gris suave exacto */
                border-radius: 12px;       /* Esquinas redondeadas */
                background-color: #ffffff;
                transition: transform 0.2s ease-in-out;
            }

            /* Título superior (Eventos creados, etc.) */
            .stat-title {
                color: #000000;            /* Negro puro */
                font-size: 0.95rem;        /* Ligeramente más pequeño */
                font-weight: 700;          /* Negrita fuerte */
                letter-spacing: -0.3px;
            }

            /* Número grande central (8, 5, 7, 459) */
            .stat-number {
                color: #0d3b66;            /* Color azul marino oscuro exacto */
                font-size: 3rem;           /* Tamaño grande */
                font-weight: 700;
                line-height: 1;            /* Quita espacio extra arriba/abajo */
                margin-top: 15px;
                margin-bottom: 5px;
            }

            /* Texto inferior (Eventos, Reservas) */
            .stat-label {
                color: #000000;
                font-size: 1rem;
                font-weight: 700;
            }
        </style>
        </head>
        <body>

        <div class="container">
            <!-- El sistema de rejilla: row-cols-1 para móvil, row-cols-md-4 para escritorio, con g-4 de separación -->
            <div class="row row-cols-1 row-cols-md-4 g-4 text-start">

                <!-- Tarjeta 1: Eventos creados -->
                <div class="col">
                    <div class="stat-card h-100 p-4">
                        <div class="stat-title">Eventos creados</div>
                        <div class="stat-number">8</div>
                        <div class="stat-label">Eventos</div>
                    </div>
                </div>

                <!-- Tarjeta 2: Eventos publicados -->
                <div class="col">
                    <div class="stat-card h-100 p-4">
                        <div class="stat-title">Eventos publicados</div>
                        <div class="stat-number">5</div>
                        <div class="stat-label">Eventos</div>
                    </div>
                </div>

                <!-- Tarjeta 3: Próximos eventos -->
                <div class="col">
                    <div class="stat-card h-100 p-4">
                        <div class="stat-title">Próximos eventos</div>
                        <div class="stat-number">7</div>
                        <div class="stat-label">Eventos</div>
                    </div>
                </div>

                <!-- Tarjeta 4: Reservas totales -->
                <div class="col">
                    <div class="stat-card h-100 p-4">
                        <div class="stat-title">Reservas totales</div>
                        <div class="stat-number">459</div>
                        <div class="stat-label">Reservas</div>
                    </div>
                </div>

            </div>
        </div>

        <!-- ESTILOS ADICIONALES PARA LAS TARJETAS DE EVENTOS -->
        <style>
            .event-card {
                background-color: #ffffff;
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 16px;
                transition: box-shadow 0.2s ease-in-out;
            }

            .event-card:hover {
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            }

            /* Imagen del evento con esquinas redondeadas y tamaño fijo */
            .event-img {
                width: 220px;
                height: 120px;
                object-fit: cover;
                border-radius: 8px;
            }

            /* Título del evento */
            .event-title {
                font-weight: 700;
                font-size: 1rem;
                color: #000000;
                line-height: 1.3;
                max-width: 350px;
            }

            /* Datos del evento (ubicación y fecha) */
            .event-detail {
                font-size: 0.9rem;
                color: #6c757d;
            }

            /* Botón azul oscuro "Ver detalles" */
            .btn-details {
                background-color: #002b49; /* Azul marino UTEZ */
                color: #ffffff;
                font-weight: 600;
                font-size: 0.88rem;
                padding: 8px 20px;
                border-radius: 6px;
                text-decoration: none;
                transition: background-color 0.2s;
            }

            .btn-details:hover {
                background-color: #001f35;
                color: #ffffff;
            }
        </style>

        <!-- SECCIÓN "MIS EVENTOS" -->
        <div class="mt-5">

            <!-- Encabezado: Título y enlace 'Ver todos' -->
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h3 class="fw-bold m-0 text-dark" style="font-size: 1.5rem;">Mis eventos</h3>
                <a href="dashboardOrganizadorVerTodo.jsp" class="text-dark fw-bold text-decoration-none small">
                    Ver todos &darr;
                </a>
            </div>

            <!-- LISTA DE TARJETAS (SE REPITEN 3 VECES) -->
            <div class="d-flex flex-column gap-3">

                <!-- TARJETA 1 -->
                <div class="event-card d-flex align-items-center justify-content-between flex-wrap gap-3">
                    <!-- Lado izquierdo: Imagen e Información -->
                    <div class="d-flex align-items-center gap-4 flex-wrap">
                        <img src="assets/img/evento_futbol.png" alt="Evento" class="event-img">
                        <div>
                            <h5 class="event-title mb-2">Transmisión en vivo Partido México vs Sudáfrica</h5>
                            <p class="event-detail mb-1">Ubicación: Auditorio Pacheco</p>
                            <p class="event-detail m-0">11 de Junio - 13:00 Hrs.</p>
                        </div>
                    </div>
                    <!-- Lado derecho: Botón -->
                    <div>
                        <a href="#" class="btn-details d-inline-block">Ver detalles</a>
                    </div>
                </div>

                <!-- TARJETA 2 -->
                <div class="event-card d-flex align-items-center justify-content-between flex-wrap gap-3">
                    <!-- Lado izquierdo: Imagen e Información -->
                    <div class="d-flex align-items-center gap-4 flex-wrap">
                        <img src="assets/img/evento_futbol.png" alt="Evento" class="event-img">
                        <div>
                            <h5 class="event-title mb-2">Transmisión en vivo Partido México vs Sudáfrica</h5>
                            <p class="event-detail mb-1">Ubicación: Auditorio Pacheco</p>
                            <p class="event-detail m-0">11 de Junio - 13:00 Hrs.</p>
                        </div>
                    </div>
                    <!-- Lado derecho: Botón -->
                    <div>
                        <a href="#" class="btn-details d-inline-block">Ver detalles</a>
                    </div>
                </div>

                <!-- TARJETA 3 -->
                <div class="event-card d-flex align-items-center justify-content-between flex-wrap gap-3">
                    <!-- Lado izquierdo: Imagen e Información -->
                    <div class="d-flex align-items-center gap-4 flex-wrap">
                        <img src="assets/img/evento_futbol.png" alt="Evento" class="event-img">
                        <div>
                            <h5 class="event-title mb-2">Transmisión en vivo Partido México vs Sudáfrica</h5>
                            <p class="event-detail mb-1">Ubicación: Auditorio Pacheco</p>
                            <p class="event-detail m-0">11 de Junio - 13:00 Hrs.</p>
                        </div>
                    </div>
                    <!-- Lado derecho: Botón -->
                    <div>
                        <a href="#" class="btn-details d-inline-block">Ver detalles</a>
                    </div>
                </div>

            </div>
        </div>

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
