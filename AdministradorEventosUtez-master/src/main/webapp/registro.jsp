<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Registro</title>
    <link rel="stylesheet" href="assets/css/bootstrap.css">
    <link rel="stylesheet" href="assets/css/bi/bootstrap-icons.css">
    <link rel="stylesheet" href="assets/css/menu.css">
    <style>
        body {background-color: #ffffff;}
    </style>
</head>
<body>
<div class="login-wrapper">
    <!-- Barra lateral azul (Izquierda) -->
    <aside class="sidebar-azul">
        <div class="sidebar-content">
            <!-- Tu icono redondo -->
            <div class="icono-contenedor">
                <i class="bire bi-person" style="color: #002E60"></i>
                <br>
            </div>
            <br>
            <p><b>¡Únete a la comunidad <br>UTEZ y participa en todos <br> nuestros eventos!</b></p>
        </div>
    </aside>
    <main class="form-container">

        <div class="container">
            <div class="row">
                <div class="col-12 col-md-8 col-lg-5">

                    <div class="mb-3">
                        <div>
                            <img src="assets/img/logoUtez.png" width="150px" height="90px">
                        </div>
                        <br>
                        <h2 class="fw-bold h4 text-dark">Crear Cuenta</h2>
                        <p class="text-muted small">Completa tus datos para registrarte</p>
                    </div>
                    <form action="login.jsp" method="post">

                        <div class="mb-3">
                            <label for="txtNombre" class="form-label">Nombre(s): *</label>
                            <input value="" type="text" class="form-control" id="txtNombre" name="nombre" placeholder="Nombre" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtApellidoP" class="form-label">Apellido Paterno: *</label>
                            <input value="" type="text" class="form-control" id="txtApellidoP" name="apellidoP" placeholder="Apellidos" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtApellidoM" class="form-label">Apellido Materno: *</label>
                            <input value="" type="text" class="form-control" id="txtApellidoM" name="apellidoM" placeholder="Apellidos" required>
                        </div>

                        <div class="mb-3">
                            <label for="txtCorreo" class="form-label">Correo electrónico: *</label>
                            <input value="" type="email" class="form-control" id="txtCorreo" name="correo" placeholder="Correo electrónico" required>

                        </div>

                        <div class="mb-3">
                            <label for="txtCorreo" class="form-label">Número de telefono: *</label>
                            <input value="" type="text" class="form-control" id="txtTelefono" name="telefono" placeholder="Telefono" required>

                        </div>

                        <div class="mb-4">
                            <label for="txtPassword" class="form-label">Contraseña</label>
                            <div class="password-wrapper">
                                <input type="password" class="form-control" id="txtPassword" name="contra1" placeholder="Contraseña">
                                <!-- Usamos clases en vez de IDs para el botón e icono -->
                                <button type="button" class="toggle-password">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="txtPasswordConfirm" class="form-label">Repite tu Contraseña</label>
                            <div class="password-wrapper">
                                <!-- Nota que este ID ahora es diferente: txtPasswordConfirm -->
                                <input type="password" class="form-control" id="txtPasswordConfirm" name="contra2" placeholder="Contraseña">
                                <button type="button" class="toggle-password">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="rol" class="form-label">Soy:</label>
                            <select class="form-select" id="rol" name="rol" required>
                                <option value="" selected disabled>Selecciona una opción...</option>
                                <option value="Administrador">Administrador</option>
                                <option value="Organizador">Organizador</option>
                                <option value="Asistente">Asistente</option>
                            </select>
                        </div>


                        <button class="btn  py-2" type="submit">Registrarme </button>
                        <br>
                        <div class="d-flex flex-column align-items-center gap-2 small mt-2">
                            <div>
                                <span>¿Ya tienes una cuenta?</span>
                                <a href="login.jsp" class="text-decoration-none" style="color: #000000"><b>Inicia sesión aquí</b></a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="assets/js/bootstrap.js"></script>
        <script>
            // 1. Seleccionamos los elementos de nuestro HTML
            const passwordInput = document.getElementById('txtPassword');
            const toggleButton = document.getElementById('toggleBtn');
            const eyeIcon = document.getElementById('eyeIcon');

            // 2. Escuchamos el clic en el botón del ojo
            toggleButton.addEventListener('click', () => {
                // Comprobamos si el tipo de input actual es "password"
                const isPassword = passwordInput.type === 'txtPassword';

                // Si era password lo cambia a text, si era text lo regresa a password
                passwordInput.type = isPassword ? 'text' : 'txtPassword';

                // Intercambiamos las clases de Bootstrap Icons según el estado
                if (isPassword) {
                    // Al mostrar el texto, ponemos el ojo con la línea diagonal
                    eyeIcon.classList.remove('bi-eye');
                    eyeIcon.classList.add('bi-eye-slash');
                } else {
                    // Al volver a ocultar el texto, regresamos al ojo normal
                    eyeIcon.classList.remove('bi-eye-slash');
                    eyeIcon.classList.add('bi-eye');
                }
            });
        </script>

    </main>
</div>
</body>
</html>