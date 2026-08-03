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

    <!-- ESTILOS ADICIONALES PARA LA VISTA DE DETALLE -->
    <style>
        /* Flecha de regresar */
        .btn-back {
            color: #000;
            font-size: 1.25rem;
            text-decoration: none;
            transition: opacity 0.2s;
        }
        .btn-back:hover {
            opacity: 0.7;
        }

        /* Imagen principal del evento */
        .event-detail-img {
            width: 100%;
            max-width: 500px;
            border-radius: 12px;
            object-fit: cover;
        }

        /* Insignia / Badge "Deportivo" */
        .badge-category {
            border: 1.5px solid #00a878;
            color: #00a878;
            background-color: transparent;
            border-radius: 50px;
            padding: 6px 24px;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-block;
        }

        /* Estilo de la tabla de detalles */
        .event-info-table td {
            padding-top: 12px;
            padding-bottom: 12px;
            border: none;
        }
        .event-info-label {
            color: #4b5563;
            font-size: 0.95rem;
            width: 160px;
        }
        .event-info-value {
            color: #111827;
            font-size: 0.95rem;
        }

        /* Botón verde "Editar evento" */
        .btn-edit-event {
            background-color: #009966;
            color: #ffffff;
            font-weight: 700;
            border: none;
            border-radius: 8px;
            padding: 12px;
            width: 100%;
            font-size: 1rem;
            transition: background-color 0.2s;
        }
        .btn-edit-event:hover {
            background-color: #007a52;
            color: #ffffff;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL DE LA VISTA DE DETALLE -->
    <div class="container-fluid p-4">

        <!-- Flecha de regreso -->
        <div class="mb-4">
            <a href="javascript:history.back()" class="btn-back">
                <i class="bi bi-arrow-left"></i>
            </a>
        </div>

        <!-- Estructura principal en 2 Columnas -->
        <div class="row g-5">

            <!-- COLUMNA IZQUIERDA: Imagen y Descripción -->
            <div class="col-12 col-lg-6">
                <img src="assets/img/evento_futbol.png" alt="La gran fiesta del futbol" class="event-detail-img mb-4">

                <h5 class="fw-bold text-dark mb-2">Descripción</h5>
                <p class="text-secondary" style="font-size: 0.9rem; line-height: 1.6;">
                    Te invitamos a participar en La Gran Fiesta del Fútbol UTEZ, un espacio
                    universitario dedicado a promover el sano esparcimiento, el trabajo en
                    equipo y la pasión por el deporte. No importa cuál sea tu posición en la
                    cancha, podrás disfrutar del fútbol al máximo.
                </p>
            </div>

            <!-- COLUMNA DERECHA: Título, Badge, Tabla de Información y Botón -->
            <div class="col-12 col-lg-6 d-flex flex-column justify-content-between">
                <div>
                    <!-- Título del Evento -->
                    <h1 class="fw-bold text-dark mb-3" style="font-size: 2rem;">La gran fiesta del futbol</h1>

                    <!-- Badge / Etiqueta de Categoría -->
                    <div class="mb-5">
                        <span class="badge-category">Deportivo</span>
                    </div>

                    <!-- Lista / Tabla de Datos del Evento -->
                    <table class="table event-info-table mb-4">
                        <tbody>
                        <tr>
                            <td class="event-info-label">Fecha</td>
                            <td class="event-info-value">11/Junio/2026</td>
                        </tr>
                        <tr>
                            <td class="event-info-label">Hora</td>
                            <td class="event-info-value">13 Hrs.</td>
                        </tr>
                        <tr>
                            <td class="event-info-label">Lugar</td>
                            <td class="event-info-value">Auditorio Pacheco</td>
                        </tr>
                        <tr>
                            <td class="event-info-label">Organizador</td>
                            <td class="event-info-value">División de deportiva</td>
                        </tr>
                        <tr>
                            <td class="event-info-label">Reservas Máximas</td>
                            <td class="event-info-value">0/80 lugares</td>
                        </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Botón de Editar Evento -->
                <div class="mt-4">
                    <button type="button" class="btn btn-edit-event">
                        Editar evento
                    </button>
                </div>
            </div>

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
