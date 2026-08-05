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


    <!-- ESTILOS ADICIONALES PARA LA VISTA DETALLE DE RESERVA -->
    <style>
        /* Botón Volver / Flecha */
        .btn-back-arrow {
            color: #000000;
            font-size: 1.25rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            transition: opacity 0.2s;
        }
        .btn-back-arrow:hover {
            opacity: 0.7;
            color: #000000;
        }

        /* Línea divisora del título */
        .title-divider {
            border-bottom: 1.5px solid #111827;
            margin-bottom: 24px;
        }

        /* Tarjeta del Evento */
        .reserva-event-card {
            background-color: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 16px;
        }

        .reserva-event-img {
            width: 210px;
            height: 110px;
            object-fit: cover;
            border-radius: 8px;
        }

        /* Textos de detalle */
        .detail-text-muted {
            color: #8c939d;
            font-size: 0.95rem;
        }

        /* Banner verde de Reservas Disponibles */
        .available-seats-banner {
            background-color: #e6f7f2;
            border: 1.5px solid #00c9a7;
            border-radius: 6px;
            color: #00c9a7;
            font-weight: 700;
            font-size: 0.95rem;
            padding: 12px 16px;
        }

        /* Sección Total */
        .total-section {
            font-size: 1.05rem;
            font-weight: 700;
            color: #000000;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL -->
    <div class="container-fluid p-4">

        <!-- Flecha para Regresar -->
        <div class="mb-3">
            <a href="javascript:history.back()" class="btn-back-arrow">
                <i class="bi bi-arrow-left fs-4"></i>
            </a>
        </div>

        <!-- Título Principal con Línea Subrayada -->
        <div class="title-divider pb-2">
            <h1 class="fw-bold text-dark m-0" style="font-size: 2rem;">Reserva</h1>
        </div>

        <!-- CONTENIDO CENTRAL (Ancho limitado para replicar diseño) -->
        <div style="max-width: 800px;">

            <!-- TARJETA DEL EVENTO RESERVADO -->
            <div class="reserva-event-card d-flex align-items-center gap-4 flex-wrap mb-4">
                <img src="assets/img/evento_drag.png" alt="Concurso de Drag UTEZ" class="reserva-event-img">
                <div>
                    <h5 class="fw-bold text-dark mb-2" style="font-size: 1.05rem;">Concurso de Drag UTEZ</h5>
                    <p class="text-secondary m-0 mb-1" style="font-size: 0.9rem;">Ubicación: Gimnasio-Auditorio</p>
                    <p class="text-secondary m-0" style="font-size: 0.9rem;">25 de Junio - 14:00 Hrs.</p>
                </div>
            </div>

            <!-- DATOS DE LA RESERVA -->
            <div class="d-flex flex-column gap-3 mb-4 ms-2">
                <div>
                    <span class="detail-text-muted">Cantidad de lugares</span>
                </div>

                <div>
                    <span class="detail-text-muted">Tania Martinez Ballesteros</span>
                </div>

                <div>
                    <span class="detail-text-muted">Fecha de reserva: 22/05/2026 10:35:07 AM</span>
                </div>

                <div>
                    <span class="detail-text-muted">Asistencia: Confirmada</span>
                </div>
            </div>

            <!-- BANNER DE CUPO DISPONIBLE -->
            <div class="available-seats-banner mb-4">
                Reservas disponibles: 120 lugares
            </div>

            <!-- FILA DE TOTAL -->
            <div class="total-section d-flex justify-content-between align-items-center px-2 pt-2">
                <span>Total</span>
                <span>1 Lugar</span>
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
