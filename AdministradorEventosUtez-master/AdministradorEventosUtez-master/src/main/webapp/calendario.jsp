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
    <link href="assets/css/calendario.css" rel="stylesheet">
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
                    <a class="nav-link-custom" href="reservasUsuario.jsp">
                        <i class="bi bi-calendar-check fs-5"></i> <span>Mis Reservas</span>
                    </a>
                    <a class="nav-link-custom  active-custom" href="calendario.jsp">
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
            <h1 class="fw-bold text-dark m-0" style="font-size: 2.2rem; letter-spacing: -0.5px;">Calendario</h1>
            <p class="text-muted m-0 mt-1" style="font-size: 1.05rem;">Visualiza los eventos programados</p>
        </div>

        <!-- Navegación del Mes (Flechas y Título) -->
        <div class="calendar-header-nav mb-4">
            <button class="btn-calendar-arrow"><i class="bi bi-arrow-left"></i></button>
            <h2 class="calendar-month-title m-0">Julio 2026</h2>
            <button class="btn-calendar-arrow"><i class="bi bi-arrow-right"></i></button>
        </div>

        <!-- ESTRUCTURA DE LA MATRIZ DEL CALENDARIO -->
        <div class="calendar-wrapper">
            <table class="calendar-table">
                <thead>
                <tr>
                    <th>Domingo</th>
                    <th>Lunes</th>
                    <th>Martes</th>
                    <th>Miércoles</th>
                    <th>Jueves</th>
                    <th>Viernes</th>
                    <th>Sábado</th>
                </tr>
                </thead>
                <tbody>
                <!-- Semana 1 -->
                <tr>
                    <td class="empty-cell"></td>
                    <td class="empty-cell"></td>
                    <td class="empty-cell"></td>
                    <td><div class="day-number">1</div></td>
                    <td>
                        <div class="day-number">2</div>
                        <div class="calendar-event-tag">Conferencia</div>
                    </td>
                    <td><div class="day-number">3</div></td>
                    <td><div class="day-number">4</div></td>
                </tr>
                <!-- Semana 2 -->
                <tr>
                    <td><div class="day-number">5</div></td>
                    <td><div class="day-number">6</div></td>
                    <td><div class="day-number">7</div></td>
                    <td><div class="day-number">8</div></td>
                    <td><div class="day-number">9</div></td>
                    <td><div class="day-number">10</div></td>
                    <td><div class="day-number">11</div></td>
                </tr>
                <!-- Semana 3 -->
                <tr>
                    <td><div class="day-number">12</div></td>
                    <td><div class="day-number">13</div></td>
                    <td><div class="day-number">14</div></td>
                    <td><div class="day-number">15</div></td>
                    <td><div class="day-number">16</div></td>
                    <td><div class="day-number">17</div></td>
                    <td>
                        <div class="day-number">18</div>
                        <div class="calendar-event-tag">Graduación</div>
                    </td>
                </tr>
                <!-- Semana 4 -->
                <tr>
                    <td><div class="day-number">19</div></td>
                    <td><div class="day-number">20</div></td>
                    <td><div class="day-number">21</div></td>
                    <td><div class="day-number">22</div></td>
                    <td><div class="day-number">23</div></td>
                    <td><div class="day-number">24</div></td>
                    <td><div class="day-number">25</div></td>
                </tr>
                <!-- Semana 5 -->
                <tr>
                    <td><div class="day-number">26</div></td>
                    <td>
                        <div class="day-number">27</div>
                        <div class="calendar-event-tag">Torneo</div>
                    </td>
                    <td><div class="day-number">28</div></td>
                    <td><div class="day-number">29</div></td>
                    <td><div class="day-number">30</div></td>
                    <td><div class="day-number">31</div></td>
                    <td class="empty-cell"></td>
                </tr>
                </tbody>
            </table>
        </div>

    </div>

<!-- Script para captura del Nombre de la URL -->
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
