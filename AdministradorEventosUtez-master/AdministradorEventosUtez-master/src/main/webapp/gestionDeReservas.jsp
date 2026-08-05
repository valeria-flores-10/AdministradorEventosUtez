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


    <!-- ESTILOS ADICIONALES PARA LA VISTA DE RESERVAS -->
    <style>
        /* Buscador y Filtros */
        .search-reservas .input-group-text {
            background-color: #ffffff;
            border-right: none;
            border-color: #d1d5db;
            border-top-left-radius: 8px;
            border-bottom-left-radius: 8px;
        }
        .search-reservas .form-control {
            border-left: none;
            border-color: #d1d5db;
            border-top-right-radius: 8px;
            border-bottom-right-radius: 8px;
            font-size: 0.95rem;
        }
        .search-reservas .form-control:focus {
            box-shadow: none;
            border-color: #d1d5db;
        }

        .select-filtro {
            border-color: #d1d5db;
            border-radius: 8px;
            padding: 8px 16px;
            font-size: 0.95rem;
            color: #374151;
            background-color: #ffffff;
            min-width: 200px;
        }

        /* Tabla de Reservas */
        .table-reservas-container {
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            overflow: hidden;
            background-color: #ffffff;
        }

        .table-reservas {
            margin-bottom: 0;
            vertical-align: middle;
        }

        .table-reservas th {
            font-weight: 700;
            color: #000000;
            font-size: 0.9rem;
            padding: 16px;
            border-bottom: 1px solid #e5e7eb;
            background-color: #ffffff;
        }

        .table-reservas td {
            padding: 16px;
            font-size: 0.88rem;
            color: #4b5563;
            border-bottom: 1px solid #f3f4f6;
        }

        .table-reservas tbody tr:last-child td {
            border-bottom: none;
        }

        /* Badges de Estado */
        .badge-estado {
            display: inline-block;
            padding: 6px 16px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.82rem;
            text-align: center;
            min-width: 100px;
        }

        .badge-confirmada {
            background-color: #00c9a7;
            color: #ffffff;
        }

        .badge-cancelada {
            background-color: #f87171;
            color: #ffffff;
        }

        .badge-pendiente {
            background-color: #eab308;
            color: #ffffff;
        }

        /* Botón de Acción (Ojo) */
        .btn-action-view {
            color: #000000;
            font-size: 1.1rem;
            text-decoration: none;
            transition: opacity 0.2s;
        }
        .btn-action-view:hover {
            color: #002b49;
            opacity: 0.7;
        }

        /* Paginación Custom */
        .custom-pagination .page-link {
            border: none;
            color: #002b49;
            font-weight: 600;
            border-radius: 6px !important;
            margin: 0 3px;
            background-color: #eef2ff;
            padding: 6px 12px;
        }
        .custom-pagination .page-item.active .page-link {
            background-color: #002b49;
            color: #ffffff;
        }
        .custom-pagination .page-link-arrow {
            background-color: transparent !important;
            color: #9ca3af;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL -->
    <div class="container-fluid p-4">

        <!-- Encabezado de la Vista -->
        <div class="mb-4">
            <h1 class="fw-bold text-dark mb-1" style="font-size: 2rem;">Reservas</h1>
            <p class="text-secondary small m-0">Consulta y administra las reservas del sistema</p>
        </div>

        <!-- Barra de Búsqueda y Filtro Superior -->
        <div class="d-flex justify-content-between align-items-end flex-wrap gap-3 mb-4">
            <!-- Buscador -->
            <div class="input-group search-reservas" style="max-width: 360px;">
            <span class="input-group-text">
                <i class="bi bi-search text-secondary"></i>
            </span>
                <input type="text" class="form-control" placeholder="Buscar reservas...">
            </div>

            <!-- Seleccionable de Filtros -->
            <div>
                <label class="form-label fw-bold text-dark d-block mb-1" style="font-size: 1rem;">Filtrar por:</label>
                <select class="form-select select-filtro">
                    <option selected>Filtros</option>
                    <option value="confirmadas">Confirmada</option>
                    <option value="canceladas">Cancelada</option>
                    <option value="pendientes">Pendiente</option>
                </select>
            </div>
        </div>

        <!-- TABLA DE RESERVAS -->
        <div class="table-reservas-container mb-4">
            <div class="table-responsive">
                <table class="table table-reservas text-center align-middle">
                    <thead>
                    <tr>
                        <th scope="col">Código</th>
                        <th scope="col">Usuario</th>
                        <th scope="col">Evento</th>
                        <th scope="col">Fecha de reserva</th>
                        <th scope="col">Estado</th>
                        <th scope="col">Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <!-- Fila 1 -->
                    <tr>
                        <td class="fw-semibold">CIAJHDZ</td>
                        <td>Jimena Hernandez</td>
                        <td>Conferencia IA</td>
                        <td>10/03/2026 10:10 AM</td>
                        <td><span class="badge-estado badge-confirmada">Confirmada</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    <!-- Fila 2 -->
                    <tr>
                        <td class="fw-semibold">DFIWT</td>
                        <td>Ian Waldo Tellez</td>
                        <td>Danza folklorica</td>
                        <td>22/05/2026 02:30 PM</td>
                        <td><span class="badge-estado badge-cancelada">Cancelada</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    <!-- Fila 3 -->
                    <tr>
                        <td class="fw-semibold">TFTM</td>
                        <td>Tania Martinez</td>
                        <td>Torneo Futbol</td>
                        <td>04/04/2026 04:45 PM</td>
                        <td><span class="badge-estado badge-pendiente">Pendiente</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    <!-- Fila 4 -->
                    <tr>
                        <td class="fw-semibold">CIAVF</td>
                        <td>Valeria Flores</td>
                        <td>Conferencia IA</td>
                        <td>10/03/2026 10:10 AM</td>
                        <td><span class="badge-estado badge-confirmada">Confirmada</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    <!-- Fila 5 -->
                    <tr>
                        <td class="fw-semibold">GDDC</td>
                        <td>David Contreras</td>
                        <td>Graduación</td>
                        <td>30/06/2026 08:10 AM</td>
                        <td><span class="badge-estado badge-confirmada">Confirmada</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    <!-- Fila 6 -->
                    <tr>
                        <td class="fw-semibold">TBKBA</td>
                        <td>Brandon Antunez</td>
                        <td>Torneo Basketball</td>
                        <td>05/02/2026 01:10 PM</td>
                        <td><span class="badge-estado badge-pendiente">Pendiente</span></td>
                        <td><a href="#" class="btn-action-view"><i class="bi bi-eye"></i></a></td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- PAGINACIÓN -->
        <nav aria-label="Navegación de reservas">
            <ul class="pagination custom-pagination justify-content-center align-items-center">
                <li class="page-item">
                    <a class="page-link page-link-arrow" href="#"><i class="bi bi-chevron-left"></i></a>
                </li>
                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#">3</a></li>
                <li class="page-item"><span class="page-link bg-transparent text-secondary border-0">...</span></li>
                <li class="page-item"><a class="page-link" href="#">8</a></li>
                <li class="page-item"><a class="page-link" href="#">9</a></li>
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
