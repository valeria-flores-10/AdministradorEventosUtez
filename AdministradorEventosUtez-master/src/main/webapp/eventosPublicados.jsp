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
                <a class="nav-link-custom " href="inicioUsuario.jsp">
                    <i class="bi bi-house-door fs-5"></i> <span>Dashboard</span>
                </a>
                <a class="nav-link-custom active-custom" href="eventosUsuario.jsp">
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

    <!-- ESTILOS ADICIONALES PARA LA VISTA DE MIS EVENTOS -->
    <style>
        /* Input de Búsqueda con Ícono */
        .search-input-group {
            max-width: 320px;
        }
        .search-input-group .input-group-text {
            background-color: #ffffff;
            border-right: none;
            border-color: #d1d5db;
            border-top-left-radius: 8px;
            border-bottom-left-radius: 8px;
        }
        .search-input-group .form-control {
            border-left: none;
            border-color: #d1d5db;
            border-top-right-radius: 8px;
            border-bottom-right-radius: 8px;
            font-size: 0.95rem;
        }
        .search-input-group .form-control:focus {
            box-shadow: none;
            border-color: #d1d5db;
        }

        /* Pestaña / Tab "Todos" con línea inferior */
        .tab-todos-container {
            border-bottom: 2px solid #111827;
            margin-bottom: 24px;
        }
        .tab-todos-title {
            font-weight: 700;
            font-size: 1.1rem;
            color: #000000;
            display: inline-block;
            padding-bottom: 6px;
        }

        /* Estilos de la Tarjeta del Evento */
        .event-card-item {
            background-color: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 16px;
            transition: box-shadow 0.2s ease-in-out;
        }
        .event-card-item:hover {
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        /* Imagen del evento */
        .event-card-img {
            width: 210px;
            height: 110px;
            object-fit: cover;
            border-radius: 8px;
        }

        /* Botón "Eliminar" (Borde azul marino) */
        .btn-outline-navy {
            border: 1.5px solid #002b49;
            color: #002b49;
            background-color: transparent;
            font-weight: 700;
            font-size: 0.88rem;
            padding: 8px 24px;
            border-radius: 6px;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-outline-navy:hover {
            background-color: #f0f4f8;
            color: #002b49;
        }

        /* Botón "Ver evento" (Sólido azul marino) */
        .btn-solid-navy {
            background-color: #002b49;
            color: #ffffff;
            font-weight: 700;
            font-size: 0.88rem;
            padding: 8px 24px;
            border-radius: 6px;
            text-decoration: none;
            transition: background-color 0.2s;
        }
        .btn-solid-navy:hover {
            background-color: #001f35;
            color: #ffffff;
        }

        /* Estilos de Paginación */
        .custom-pagination .page-link {
            border: none;
            color: #002b49;
            font-weight: 600;
            border-radius: 6px !important;
            margin: 0 3px;
            background-color: #eef2ff; /* Morado/Azul claro suave */
            padding: 6px 12px;
        }
        .custom-pagination .page-item.active .page-link {
            background-color: #002b49; /* Activo azul oscuro */
            color: #ffffff;
        }
        .custom-pagination .page-link-arrow {
            background-color: transparent !important;
            color: #9ca3af;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL DE LA VISTA -->
    <div class="container-fluid p-4">

        <!-- ENCABEZADO: Título/Subtítulo (Izq) + Buscador (Der) -->
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
            <div>
                <h1 class="fw-bold text-dark mb-1" style="font-size: 2rem;">Mis eventos</h1>
                <p class="text-secondary small m-0">Gestiona los eventos que has creado</p>
            </div>

            <!-- Campo de Búsqueda -->
            <div class="input-group search-input-group">
            <span class="input-group-text">
                <i class="bi bi-search text-secondary"></i>
            </span>
                <input type="text" class="form-control" placeholder="Buscar eventos...">
            </div>
        </div>

        <!-- PESTAÑA DE SELECCIÓN "Todos" -->
        <div class="tab-todos-container">
            <span class="tab-todos-title">Todos</span>
        </div>

        <!-- LISTA DE EVENTOS -->
        <div class="d-flex flex-column gap-3 mb-5">

            <!-- TARJETA 1: Concurso Drag -->
            <div class="event-card-item d-flex align-items-center justify-content-between flex-wrap gap-3">
                <div class="d-flex align-items-center gap-4 flex-wrap">
                    <img src="assets/img/evento_drag.png" alt="Concurso de Drag UTEZ" class="event-card-img">
                    <div>
                        <h5 class="fw-bold text-dark mb-2" style="font-size: 1rem;">Concurso de Drag UTEZ</h5>
                        <p class="text-secondary m-0 mb-1" style="font-size: 0.9rem;">Ubicación: Gimnasio-Auditorio</p>
                        <p class="text-secondary m-0" style="font-size: 0.9rem;">25 de Junio - 14:00 Hrs.</p>
                    </div>
                </div>
                <!-- Acciones -->
                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-outline-navy">Eliminar</button>
                    <a href="detalleEvento.jsp" class="btn btn-solid-navy">Ver evento</a>
                </div>
            </div>

            <!-- TARJETA 2: Partido de Fútbol -->
            <div class="event-card-item d-flex align-items-center justify-content-between flex-wrap gap-3">
                <div class="d-flex align-items-center gap-4 flex-wrap">
                    <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="event-card-img">
                    <div>
                        <h5 class="fw-bold text-dark mb-2" style="font-size: 1rem; max-width: 380px;">Transmisión en vivo Partido México vs Sudáfrica</h5>
                        <p class="text-secondary m-0 mb-1" style="font-size: 0.9rem;">Ubicación: Auditorio Pacheco</p>
                        <p class="text-secondary m-0" style="font-size: 0.9rem;">11 de Junio - 13:00 Hrs.</p>
                    </div>
                </div>
                <!-- Acciones -->
                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-outline-navy">Eliminar</button>
                    <a href="detalleEvento.jsp" class="btn btn-solid-navy">Ver evento</a>
                </div>
            </div>

            <!-- TARJETA 3: Partido de Fútbol -->
            <div class="event-card-item d-flex align-items-center justify-content-between flex-wrap gap-3">
                <div class="d-flex align-items-center gap-4 flex-wrap">
                    <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="event-card-img">
                    <div>
                        <h5 class="fw-bold text-dark mb-2" style="font-size: 1rem; max-width: 380px;">Transmisión en vivo Partido México vs Sudáfrica</h5>
                        <p class="text-secondary m-0 mb-1" style="font-size: 0.9rem;">Ubicación: Auditorio Pacheco</p>
                        <p class="text-secondary m-0" style="font-size: 0.9rem;">11 de Junio - 13:00 Hrs.</p>
                    </div>
                </div>
                <!-- Acciones -->
                <div class="d-flex align-items-center gap-2">
                    <button type="button" class="btn btn-outline-navy">Eliminar</button>
                    <a href="detalleEvento.jsp" class="btn btn-solid-navy">Ver evento</a>
                </div>
            </div>

        </div>

        <!-- PAGINACIÓN INFERIOR -->
        <nav aria-label="Navegación de páginas">
            <ul class="pagination custom-pagination justify-content-center align-items-center">
                <li class="page-item">
                    <a class="page-link page-link-arrow" href="#"><i class="bi bi-chevron-left"></i></a>
                </li>
                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#">3</a></li>
                <li class="page-item"><a class="page-link" href="#">4</a></li>
                <li class="page-item"><a class="page-link" href="#">5</a></li>
                <li class="page-item"><a class="page-link" href="#">6</a></li>
                <li class="page-item">
                    <a class="page-link page-link-arrow" href="#"><i class="bi bi-chevron-right"></i></a>
                </li>
            </ul>
        </nav>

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
