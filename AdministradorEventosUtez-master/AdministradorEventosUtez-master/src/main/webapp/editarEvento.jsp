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

    <!-- ESTILOS ADICIONALES PARA EL FORMULARIO DE EDITAR EVENTO -->
    <style>
        /* Flecha de regreso */
        .btn-back {
            color: #000;
            font-size: 1.25rem;
            text-decoration: none;
            transition: opacity 0.2s;
        }
        .btn-back:hover {
            opacity: 0.7;
        }

        /* Labels de los campos */
        .form-label-custom {
            font-weight: 700;
            color: #000000;
            font-size: 0.95rem;
            margin-bottom: 6px;
        }

        /* Inputs y Selects */
        .form-control-custom, .form-select-custom {
            border: 1px solid #d1d5db;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 0.95rem;
            color: #374151;
            background-color: #ffffff;
        }

        .form-control-custom:focus, .form-select-custom:focus {
            border-color: #002b49;
            box-shadow: 0 0 0 0.2rem rgba(0, 43, 73, 0.15);
        }

        .form-control-custom::placeholder, .form-select-custom {
            color: #9ca3af;
        }

        /* Recuadro de Carga de Imagen (Lado Derecho) */
        .upload-image-box {
            background-color: #cccccc;
            border-radius: 12px;
            height: 100%;
            min-height: 240px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .upload-image-box:hover {
            background-color: #c0c0c0;
        }

        /* Estilos de Botones Inferiores */
        .btn-action-cancel {
            border: 1.5px solid #002b49;
            color: #002b49;
            background-color: transparent;
            font-weight: 700;
            padding: 10px 32px;
            border-radius: 8px;
        }
        .btn-action-cancel:hover {
            background-color: #f0f4f8;
            color: #002b49;
        }

        .btn-action-navy {
            background-color: #002b49;
            color: #ffffff;
            font-weight: 700;
            padding: 10px 32px;
            border-radius: 8px;
            border: none;
        }
        .btn-action-navy:hover {
            background-color: #001f35;
            color: #ffffff;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL DEL FORMULARIO -->
    <div class="container-fluid p-4">

        <!-- Flecha de regreso -->
        <div class="mb-3">
            <a href="javascript:history.back()" class="btn-back">
                <i class="bi bi-arrow-left"></i>
            </a>
        </div>

        <!-- Encabezado de la vista -->
        <div class="mb-4">
            <h1 class="fw-bold text-dark mb-1" style="font-size: 2rem;">Editar Evento</h1>
            <p class="text-secondary small m-0">Modifica la información de tu evento</p>
        </div>

        <form>
            <!-- FILA SUPERIOR: Campos de Texto (Izq) + Carga de Imagen (Der) -->
            <div class="row g-4 mb-3">

                <!-- Columna Izquierda (Inputs principales) -->
                <div class="col-12 col-lg-6 d-flex flex-column gap-3">

                    <!-- Nombre del Evento -->
                    <div>
                        <label class="form-label form-label-custom">Nombre del evento:</label>
                        <input type="text" class="form-control form-control-custom" value="Torneo de futbol">
                    </div>

                    <!-- Categorías -->
                    <div>
                        <label class="form-label form-label-custom">Categorías</label>
                        <select class="form-select form-select-custom">
                            <option selected disabled>Seleccione una categoría</option>
                            <option value="deportivo">Deportivo</option>
                            <option value="cultural">Cultural</option>
                            <option value="academico">Académico</option>
                        </select>
                    </div>

                    <!-- Organizador / División -->
                    <div>
                        <label class="form-label form-label-custom">Organizador / División:</label>
                        <select class="form-select form-select-custom">
                            <option selected disabled>Seleccione una categoría</option>
                            <option value="deportes">División de deportiva</option>
                            <option value="difusion">Difusión cultural</option>
                        </select>
                    </div>

                </div>

                <!-- Columna Derecha (Área de Subir Imagen) -->
                <div class="col-12 col-lg-6">
                    <!-- Input oculto tipo file vinculado a la caja -->
                    <input type="file" id="inputImagenEvento" class="d-none" accept="image/png, image/jpeg, image/jpg">

                    <div class="upload-image-box text-center p-4" onclick="document.getElementById('inputImagenEvento').click();">
                        <i class="bi bi-upload fs-1 text-dark mb-2"></i>
                        <span class="fw-bold text-dark mb-1" style="font-size: 1rem;">Editar Imagen</span>
                        <span class="text-secondary small">jpg, png, jpeg</span>
                    </div>
                </div>
            </div>

            <!-- FILA FECHAS Y HORARIOS (3 Columnas) -->
            <div class="row g-3 mb-3">
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Fecha del evento:</label>
                    <input type="date" class="form-control form-control-custom" value="2026-12-22">
                </div>
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Hora inicio:</label>
                    <input type="time" class="form-control form-control-custom" value="09:45">
                </div>
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Hora fin:</label>
                    <input type="time" class="form-control form-control-custom" value="12:45">
                </div>
            </div>

            <!-- FILA UBICACIÓN Y RESERVAS MÁXIMAS -->
            <div class="row g-3 mb-3">
                <div class="col-12 col-md-6">
                    <label class="form-label form-label-custom">Ubicación</label>
                    <select class="form-select form-select-custom">
                        <option selected disabled>Seleccione una ubicación</option>
                        <option value="auditorio_pacheco">Auditorio Pacheco</option>
                        <option value="gimnasio">Gimnasio-Auditorio</option>
                    </select>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label form-label-custom">Reservas máximas:</label>
                    <input type="number" class="form-control form-control-custom" value="250">
                </div>
            </div>

            <!-- FILA DESCRIPCIÓN (Textarea largo) -->
            <div class="mb-4">
                <label class="form-label form-label-custom">Descripcion:</label>
                <textarea class="form-control form-control-custom" rows="3"></textarea>
            </div>

            <!-- BOTONERA INFERIOR (Centrada / Distribuida) -->
            <div class="d-flex justify-content-center align-items-center gap-16 pt-2">
                <button type="button" class="btn btn-action-cancel" onclick="history.back()">Cancelar</button>
                <button type="button" class="btn btn-action-navy">Eliminar evento</button>
                <button type="submit" class="btn btn-action-navy">Guardar</button>
            </div>

        </form>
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
