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
    <link href="assets/css/eventos.css" rel="stylesheet">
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
                <a class="nav-link-custom active-custom" href="eventosUsuario.jsp">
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

    <div class="content-container">
        <!-- Encabezado superior -->
        <div class="mb-4">
            <h1 class="fw-bold text-dark m-0 mb-3" style="font-size: 2.2rem;">Eventos Disponibles</h1>

            <!-- Barra de búsqueda -->
            <div class="search-wrapper">
                <i class="bi bi-search search-icon"></i>
                <input type="text" class="form-control form-control-custom search-input" placeholder="Buscar eventos...">
            </div>
        </div>

        <!-- Filtros superiores (Categorías y Ordenar por) -->
        <div class="row g-4 mb-5">
            <div class="col-md-6 col-lg-5">
                <label class="form-label fw-bold text-dark mb-2">Categorías</label>
                <select class="form-select select-custom">
                    <option selected>Todos</option>
                    <option value="1">Deportivo</option>
                    <option value="2">Cultural</option>
                    <option value="3">Académico</option>
                </select>
            </div>
            <div class="col-md-6 col-lg-5">
                <label class="form-label fw-bold text-dark mb-2">Ordenar por</label>
                <select class="form-select select-custom">
                    <option selected>Todos</option>
                    <option value="1">Más recientes</option>
                    <option value="2">Por fecha del evento</option>
                </select>
            </div>
        </div>

        <!-- LISTA DE TARJETAS DE EVENTOS -->
        <div class="events-list">

            <!-- Tarjeta 1: Fútbol -->
            <div class="event-card-wide">
                <img src="assets/img/evento_futbol.png" alt="Partido de Fútbol" class="event-img-wide">
                <div class="event-body-wide">
                    <div class="event-text-section">
                        <h5 class="fw-bold text-dark mb-2 event-title">Transmisión en vivo Partido México vs Sudáfrica</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Auditorio Pacheco</p>
                        <p class="text-muted m-0">11 de Junio - 13:00 Hrs.</p>
                    </div>
                    <div class="event-actions-section">
                        <span class="badge-category">Deportivo</span>
                        <div class="d-flex gap-2 mt-auto w-100 justify-content-end">
                            <a href="#" class="btn-action-primary">Reservar</a>
                            <a href="#" class="btn-action-secondary">Ver detalles</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tarjeta 2: Concurso Drag -->
            <div class="event-card-wide">
                <img src="assets/img/evento_drag.png" alt="Concurso Drag" class="event-img-wide">
                <div class="event-body-wide">
                    <div class="event-text-section">
                        <h5 class="fw-bold text-dark mb-2 event-title">Concurso de Drag UTEZ</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Gimnasio-Auditorio</p>
                        <p class="text-muted m-0">25 de Junio - 14:00 Hrs.</p>
                    </div>
                    <div class="event-actions-section">
                        <span class="badge-category">Deportivo</span>
                        <div class="d-flex gap-2 mt-auto w-100 justify-content-end">
                            <a href="#" class="btn-action-primary">Reservar</a>
                            <a href="#" class="btn-action-secondary">Ver detalles</a>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tarjeta 3: Concurso Investigación -->
            <div class="event-card-wide">
                <img src="assets/img/evento_kermes.png" alt="Concurso Investigación" class="event-img-wide">
                <div class="event-body-wide">
                    <div class="event-text-section">
                        <h5 class="fw-bold text-dark mb-2 event-title" style="text-transform: uppercase;">¡Inscribe a tu equipo en la kermés rodando el balón!</h5>
                        <p class="text-muted m-0 mb-1">Ubicación: Atención al estudiante DOC.1 P.A.</p>
                        <p class="text-muted m-0">Registro: del 3 al 5 de junio</p>
                    </div>
                    <div class="event-actions-section">
                        <span class="badge-category">Deportivo</span>
                        <div class="d-flex gap-2 mt-auto w-100 justify-content-end">
                            <a href="#" class="btn-action-primary">Reservar</a>
                            <a href="#" class="btn-action-secondary">Ver detalles</a>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <!-- ==========================================
           PAGINACIÓN INFERIOR
           ========================================== -->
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
</div>
<!-- Scripts e Inyección de Nombre de la URL -->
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
