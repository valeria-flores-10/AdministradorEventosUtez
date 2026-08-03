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



    <!-- ESTILOS ADICIONALES PARA EL FORMULARIO DE CREAR EVENTO -->
    <style>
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

        /* Estilo claro tipo sugerencia para Placeholders */
        .form-control-custom::placeholder {
            color: #b0b7c3 !important;
            opacity: 1;
        }

        /* Estilo para los Selects no seleccionados */
        .form-select-custom:invalid, select.form-select-custom option[value=""][disabled] {
            color: #b0b7c3;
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
            padding: 10px 40px;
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
            padding: 10px 40px;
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

        <!-- Encabezado de la vista -->
        <div class="mb-4">
            <h1 class="fw-bold text-dark mb-1" style="font-size: 2rem;">Crear Nuevo Evento</h1>
            <p class="text-secondary small m-0">Completa la información del evento</p>
        </div>

        <form>
            <!-- FILA SUPERIOR: Campos de Texto (Izq) + Carga de Imagen (Der) -->
            <div class="row g-4 mb-3">

                <!-- Columna Izquierda -->
                <div class="col-12 col-lg-6 d-flex flex-column gap-3">

                    <!-- Nombre del Evento -->
                    <div>
                        <label class="form-label form-label-custom">Nombre del evento:</label>
                        <input type="text" class="form-control form-control-custom" placeholder="Escribe el nombre del evento">
                    </div>

                    <!-- Categorías -->
                    <div>
                        <label class="form-label form-label-custom">Categorías</label>
                        <select class="form-select form-select-custom" required>
                            <option value="" selected disabled hidden>Seleccione una categoría</option>
                            <option value="deportivo" class="text-dark">Deportivo</option>
                            <option value="cultural" class="text-dark">Cultural</option>
                            <option value="academico" class="text-dark">Académico</option>
                        </select>
                    </div>

                    <!-- Organizador / División -->
                    <div>
                        <label class="form-label form-label-custom">Organizador / División:</label>
                        <select class="form-select form-select-custom" required>
                            <option value="" selected disabled hidden>Seleccione una categoría</option>
                            <option value="deportes" class="text-dark">División de deportiva</option>
                            <option value="difusion" class="text-dark">Difusión cultural</option>
                        </select>
                    </div>

                </div>

                <!-- Columna Derecha (Subir Imagen) -->
                <div class="col-12 col-lg-6">
                    <input type="file" id="inputSubirImagen" class="d-none" accept="image/png, image/jpeg, image/jpg">

                    <div class="upload-image-box text-center p-4" onclick="document.getElementById('inputSubirImagen').click();">
                        <i class="bi bi-upload fs-1 text-dark mb-2"></i>
                        <span class="fw-bold text-dark mb-1" style="font-size: 1rem;">Subir imagen</span>
                        <span class="text-secondary small">jpg, png, jpeg</span>
                    </div>
                </div>
            </div>

            <!-- FILA FECHAS Y HORARIOS (3 Columnas solo con Placeholders) -->
            <div class="row g-3 mb-3">
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Fecha del evento:</label>
                    <div class="input-group">
                        <input type="text" class="form-control form-control-custom border-end-0" placeholder="22/12/07">
                        <span class="input-group-text bg-white border-start-0 text-secondary" style="border-color: #d1d5db; border-top-right-radius: 8px; border-bottom-right-radius: 8px;">
                        <i class="bi bi-calendar3"></i>
                    </span>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Hora inicio:</label>
                    <div class="input-group">
                        <input type="text" class="form-control form-control-custom border-end-0" placeholder="9:45 am">
                        <span class="input-group-text bg-white border-start-0 text-secondary" style="border-color: #d1d5db; border-top-right-radius: 8px; border-bottom-right-radius: 8px;">
                        <i class="bi bi-clock"></i>
                    </span>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <label class="form-label form-label-custom">Hora fin:</label>
                    <div class="input-group">
                        <input type="text" class="form-control form-control-custom border-end-0" placeholder="12:45 am">
                        <span class="input-group-text bg-white border-start-0 text-secondary" style="border-color: #d1d5db; border-top-right-radius: 8px; border-bottom-right-radius: 8px;">
                        <i class="bi bi-clock"></i>
                    </span>
                    </div>
                </div>
            </div>

            <!-- FILA UBICACIÓN Y CUPO MÁXIMO -->
            <div class="row g-3 mb-3">
                <div class="col-12 col-md-6">
                    <label class="form-label form-label-custom">Ubicación</label>
                    <select class="form-select form-select-custom" required>
                        <option value="" selected disabled hidden>Seleccione una ubicación</option>
                        <option value="auditorio_pacheco" class="text-dark">Auditorio Pacheco</option>
                        <option value="gimnasio" class="text-dark">Gimnasio-Auditorio</option>
                    </select>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label form-label-custom">Cupo máximo</label>
                    <input type="text" class="form-control form-control-custom" placeholder="Escribe el cupo máximo">
                </div>
            </div>

            <!-- FILA DESCRIPCIÓN -->
            <div class="mb-4">
                <label class="form-label form-label-custom">Descripcion:</label>
                <textarea class="form-control form-control-custom" rows="3" placeholder="Añada la descripcion del evento"></textarea>
            </div>

            <!-- BOTONERA INFERIOR (Cancelar y Publicar evento) -->
            <div class="d-flex justify-content-center align-items-center gap-4 pt-2">
                <button type="button" class="btn btn-action-cancel" onclick="history.back()">Cancelar</button>
                <button type="submit" class="btn btn-action-navy">Publicar evento</button>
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
