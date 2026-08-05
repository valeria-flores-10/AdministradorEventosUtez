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


    <!-- ESTILOS ADICIONALES PARA LA VISTA MI PERFIL -->
    <style>
        /* Estilos de las etiquetas de los formularios */
        .form-label-profile {
            font-weight: 700;
            color: #000000;
            font-size: 0.9rem;
            margin-bottom: 6px;
        }

        /* Inputs generales */
        .form-control-profile {
            border: 1px solid #d1d5db;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 0.9rem;
            background-color: #ffffff;
        }

        .form-control-profile::placeholder {
            color: #c4c8d0;
        }

        .form-control-profile:focus {
            border-color: #002b49;
            box-shadow: 0 0 0 0.2rem rgba(0, 43, 73, 0.15);
        }

        /* Campo deshabilitado / gris */
        .form-control-disabled {
            background-color: #e5e7eb !important;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            padding: 10px 14px;
            color: #9ca3af;
            cursor: not-allowed;
        }

        /* Input group de contraseñas con el ícono del ojo */
        .password-input-group .form-control {
            border-right: none;
            border-top-right-radius: 0;
            border-bottom-right-radius: 0;
        }

        .password-input-group .input-group-text {
            background-color: #ffffff;
            border: 1px solid #d1d5db;
            border-left: none;
            border-top-right-radius: 8px;
            border-bottom-right-radius: 8px;
            color: #9ca3af;
            cursor: pointer;
        }

        /* Botón verde de guardar cambios */
        .btn-guardar-cambios {
            background-color: #00966d;
            color: #ffffff;
            font-weight: 700;
            font-size: 0.95rem;
            padding: 12px 60px;
            border-radius: 6px;
            border: none;
            transition: background-color 0.2s;
        }

        .btn-guardar-cambios:hover {
            background-color: #007d5b;
            color: #ffffff;
        }
    </style>

    <!-- CONTENEDOR PRINCIPAL -->
    <div class="container-fluid p-4">

        <!-- Encabezado de la Vista -->
        <div class="mb-4">
            <h1 class="fw-bold text-dark mb-1" style="font-size: 1.8rem;">Mi Perfil (Organizador)</h1>
            <p class="text-secondary small m-0">Información adicional y de contacto</p>
        </div>

        <form>
            <!-- SECCIÓN 1: INFORMACIÓN PERSONAL -->
            <div class="mb-5">
                <h4 class="fw-bold text-dark mb-3" style="font-size: 1.25rem;">Información Personal</h4>

                <div class="row g-3">
                    <!-- Nombre completo -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Nombre completo:</label>
                        <input type="text" class="form-control form-control-profile" placeholder="Ej: Juan Perez Estrada">
                    </div>

                    <!-- Teléfono -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Teléfono:</label>
                        <input type="text" class="form-control form-control-profile" placeholder="Ej: 7770011223">
                    </div>

                    <!-- Correo electrónico -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Correo electrónico:</label>
                        <input type="email" class="form-control form-control-profile" placeholder="Ej: juanperez2026@gmail.com">
                    </div>
                </div>
            </div>

            <!-- SECCIÓN 2: CAMBIAR CONTRASEÑA -->
            <div class="mb-5">
                <h4 class="fw-bold text-dark mb-3" style="font-size: 1.25rem;">Cambiar Contraseña</h4>

                <div class="row g-3">
                    <!-- Contraseña actual (Campo Gris/Inhabilitado) -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Contraseña actual:</label>
                        <input type="password" class="form-control form-control-disabled" value="********" readonly tabindex="-1">
                    </div>

                    <!-- Contraseña nueva con Ojo -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Contraseña nueva:</label>
                        <div class="input-group password-input-group">
                            <input type="password" id="inputNewPassword" class="form-control form-control-profile" placeholder="*********">
                            <span class="input-group-text" onclick="togglePasswordVisibility('inputNewPassword', 'iconNewPassword')">
                            <i class="bi bi-eye" id="iconNewPassword"></i>
                        </span>
                        </div>
                    </div>

                    <!-- Confirmar contraseña con Ojo -->
                    <div class="col-12 col-md-4">
                        <label class="form-label form-label-profile">Confirmar contraseña:</label>
                        <div class="input-group password-input-group">
                            <input type="password" id="inputConfirmPassword" class="form-control form-control-profile" placeholder="*********">
                            <span class="input-group-text" onclick="togglePasswordVisibility('inputConfirmPassword', 'iconConfirmPassword')">
                            <i class="bi bi-eye" id="iconConfirmPassword"></i>
                        </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- BOTÓN INFERIOR DE GUARDAR CAMBIOS -->
            <div class="d-flex justify-content-center pt-3">
                <button type="submit" class="btn btn-guardar-cambios">Guardar cambios</button>
            </div>

        </form>
    </div>

    <!-- SCRIPT OPCIONAL PARA ALTERNAR VER/OCULTAR CONTRASEÑA -->
    <script>
        function togglePasswordVisibility(inputId, iconId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(iconId);

            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }
    </script>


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
