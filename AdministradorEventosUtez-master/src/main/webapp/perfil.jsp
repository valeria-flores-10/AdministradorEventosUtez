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
    <title>Perfil</title>
</head>
<div>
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
            <a class="nav-link-custom" href="inicioUsuario.jsp">
                <i class="bi bi-house-door fs-5"></i> <span>Inicio</span>
            </a>
            <a class="nav-link-custom" href="eventosUsuario.jsp">
                <i class="bi bi-calendar-event fs-5"></i> <span>Eventos</span>
            </a>
            <a class="nav-link-custom" href="reservasUsuario.jsp">
                <i class="bi bi-calendar-check fs-5"></i> <span>Mis Reservas</span>
            </a>
            <a class="nav-link-custom" href="calendario.jsp">
                <i class="bi bi-calendar3 fs-5"></i> <span>Calendario</span>
            </a>
            <a class="nav-link-custom active-custom" href="#">
                <i class="bi bi-person fs-5"></i> <span>Perfil</span>
            </a>
        </nav>
    </div>

    <!-- Bloque Inferior: Perfil de Usuario y Cierre de Sesión -->
    <div>
        <hr class="text-muted my-4">
        <!-- Detalle del Asistente -->
        <div class="text-center mb-4">
            <img src="tu-avatar-asistente.png" alt="Avatar" class="profile-avatar mb-2">
            <div class="text-muted small">Asistente</div>
            <div class="fw-bold text-dark fs-5">
                <p id="nombre_usuario"></p>
            </div>
        </div>
        <!-- Botón Cerrar Sesión -->
        <a class="btn-logout w-100" href="index.jsp">
            <i class="bi bi-box-arrow-left fs-5"></i> Cerrar sesión
        </a>
    </div>
</div>

<!-- Bloque de datos -->
<div class="content-container">
    <!-- Encabezado de sección -->
    <div class="mb-4">
        <h1 class="fw-bold text-dark m-0" style="font-size: 2rem;">Mi perfil</h1>
        <p class="text-muted fs-5 m-0">Gestiona tu información personal</p>
    </div>

    <form action="ActualizarPerfilServlet" method="POST">

        <!-- SECCIÓN: Información personal -->
        <div class="card-custom">
            <h5 class="fw-bold text-dark mb-4">Información personal</h5>

            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <label for="txtNombre" class="form-label form-label-custom">Nombre:</label>
                    <input type="text" class="form-control form-control-custom w-100" id="txtNombre" name="nombre" placeholder="Ej: Jimena">
                </div>
                <div class="col-md-4">
                    <label for="txtApellidoPaterno" class="form-label form-label-custom">Apellido materno:</label>
                    <input type="text" class="form-control form-control-custom w-100" id="txtApellidoPaterno" name="apellido_paterno" placeholder="Ej: Hernandez">
                </div>
                <div class="col-md-4">
                    <label for="txtApellidoMaterno" class="form-label form-label-custom">Apellido Materno:</label>
                    <input type="text" class="form-control form-control-custom w-100" id="txtApellidoMaterno" name="apellido_materno" placeholder="Perez">
                </div>
            </div>

            <div class="row g-4">
                <div class="col-md-5">
                    <label for="txtEmail" class="form-label form-label-custom">Correo electronico:</label>
                    <input type="email" class="form-control form-control-custom w-100" id="txtEmail" name="correo" placeholder="valeriajfp10@utez.edu.mx">
                </div>
                <div class="col-md-4">
                    <label for="txtTelefono" class="form-label form-label-custom">Telefono:</label>
                    <input type="tel" class="form-control form-control-custom w-100" id="txtTelefono" name="telefono" placeholder="7774987046">
                </div>
            </div>
        </div>

        <!-- SECCIÓN: Cambiar Contraseña -->
        <div class="card-custom">
            <h5 class="fw-bold text-dark mb-4">Cambiar Contraseña</h5>

            <div class="row g-4">
                <div class="col-md-4">
                    <label for="txtPasswordActual" class="form-label form-label-custom">Contraseña Actual:</label>
                    <div class="input-group-password">
                        <input type="password" class="form-control form-control-custom w-100" id="txtPasswordActual" name="password_actual" placeholder="••••••••">
                    </div>
                </div>
                <div class="col-md-4">
                    <label for="txtPasswordNueva" class="form-label form-label-custom">Nueva Contraseña:</label>
                    <div class="input-group-password">
                        <input type="password" class="form-control form-control-custom w-100" id="txtPasswordNueva" name="password_nueva" placeholder="••••••••">
                        <i class="bi bi-eye password-toggle" onclick="togglePassword('txtPasswordNueva', this)"></i>
                    </div>
                </div>
                <div class="col-md-4">
                    <label for="txtPasswordConfirmar" class="form-label form-label-custom">Confirmar Nueva Contraseña:</label>
                    <div class="input-group-password">
                        <input type="password" class="form-control form-control-custom w-100" id="txtPasswordConfirmar" name="password_confirmar" placeholder="••••••••">
                        <i class="bi bi-eye password-toggle" onclick="togglePassword('txtPasswordConfirmar', this)"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Botón Guardar Cambios Centrado -->
        <div class="text-center mt-4">
            <button type="submit" class="btn-submit-custom">Guardar cambios</button>
        </div>

    </form>
</div>
</div>
</div>
<!-- JS de Bootstrap 5 -->
<script src="https://jsdelivr.net"></script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        // ==========================================
        // 1. CAPTURA DE PARÁMETROS DESDE LA URL
        // ==========================================

        // Obtiene la cadena de texto de la barra de direcciones (ej: ?txt=Hernandez&nombre_usuario=Jimena)
        const barraBusqueda = window.location.search;
        const parametros = new URLSearchParams(barraBusqueda);

        // Extrae los valores usando el nombre exacto de tus variables
        const apellidoUrl = parametros.get("txt");
        const nombreUrl = parametros.get("nombre_usuario");

        // Si existe el parámetro "nombre_usuario", actualiza la barra lateral y el input del formulario
        if (nombreUrl) {
            // Limpia el formato de la URL (por ejemplo, cambia %20 por espacios reales)
            const nombreLimpio = decodeURIComponent(nombreUrl);

            // Actualiza el texto de la barra lateral de usuario
            const elementoNombreLateral = document.querySelector(".nombre-lateral");
            if (elementoNombreLateral) {
                elementoNombreLateral.textContent = nombreLimpio;
            }

            // Rellena automáticamente el input de "Nombre" en el formulario
            const inputNombre = document.getElementById("txtNombre");
            if (inputNombre) {
                inputNombre.value = nombreLimpio;
            }
        }

        // Si existe el parámetro de apellido ("txt"), rellena el input de Apellido Paterno
        if (apellidoUrl) {
            const apellidoLimpio = decodeURIComponent(apellidoUrl);
            const inputApellidoPaterno = document.getElementById("txtApellidoPaterno");
            if (inputApellidoPaterno) {
                inputApellidoPaterno.value = apellidoLimpio;
            }
        }


        // ==========================================
        // 2. INTERACTIVIDAD PARA MOSTRAR/OCULTAR CONTRASEÑA
        // ==========================================

        // Función global para cambiar el tipo de input entre password y text
        window.togglePassword = function (inputId, icono) {
            const inputContrasena = document.getElementById(inputId);

            if (inputContrasena) {
                if (inputContrasena.type === "password") {
                    // Muestra la contraseña cambiando el tipo a text
                    inputContrasena.type = "text";
                    // Cambia el icono al ojo con una línea diagonal (ocultar)
                    icono.classList.remove("bi-eye");
                    icono.classList.add("bi-eye-slash");
                } else {
                    // Oculta la contraseña regresando a tipo password
                    inputContrasena.type = "password";
                    // Regresa al icono de ojo normal (mostrar)
                    icono.classList.remove("bi-eye-slash");
                    icono.classList.add("bi-eye");
                }
            }
        };
    });
</script>
</body>
</html>