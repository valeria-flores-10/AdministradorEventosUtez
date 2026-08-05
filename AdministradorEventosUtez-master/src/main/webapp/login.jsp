<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Iniciar sesión</title>
    <link rel="stylesheet" href="assets/css/bootstrap.css">
    <link rel="stylesheet" href="assets/css/menu.css">
    <link rel="stylesheet" href="assets/css/bi/bootstrap-icons.css">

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
                <img src="assets/img/icono_inicio.jpg" alt="Icono UTEZ" style="border-radius: 8px">
                <br>
            </div>
            <br>
            <p><b>Bienvenido de nuevo al <br>Sistema de eventos UTEZ</b></p>
        </div>
    </aside>
    <main class="form-container">
        <a href="index.jsp" class="flecha-regresar">
            <i class="bi bi-arrow-left"></i>
        </a>


<div class="container">
    <div class="row">
        <div class="col-12 col-md-6 col-lg-4">
            <div>
                <div>
                    <img src="assets/img/logoUtez.png" width="150px" height="90px">
                </div>
                         <br>
                        <h4 class="fw-bold">Iniciar sesión</h4>
                        <p>Accede a tu cuenta</p>
                    </div>
                        </div>
                            </div>
                        </div>
                        <br>
                    <form action="inicioUsuario.jsp" method="post" >

                        <div class=" mb-3">
                            <label for="txtUsuario" class="form-label">Correo electronico: *</label>
                            <input type="text" class="form-control" id="txtUsuario" name="email" placeholder="Ej.usuario@gmail.com" required>
                        </div>

                        <div class="mb-3">
                            <label for="txtPassword" class="form-label">Contraseña: *</label>
                            <div class="password-wrapper">
                            <input type="password" class="form-control bi bi-eye" id="txtPassword" name="contra" placeholder="Contraseña" style="color:#cccccc" required >
                            <button type="button" class="toggle-password" id="toggleBtn">
                                <!-- Icono inicial (ojo abierto) -->
                                <i class="bi bi-eye" id="eyeIcon"></i>
                            </button>
                            </div>
                        </div>
                        <br>

                        <div class="d-flex flex-column align-items-center gap-2 small mt-2">
                            <a href="recuperar_contra.jsp" class="contra" >¿Olvidaste tu contraseña?</a>
                        </div>
                        <br>

                        <button class="btn w-100 py-2" type="submit">Iniciar Sesión</button>
                        <br>

                        <div class="d-flex flex-column align-items-center gap-2 small mt-2">
                            <div>
                                <span >¿No tienes cuenta?</span>
                                <a href="registro.jsp" class="text-decoration-none" style="color: #000000"><b>Regístrate</b></a>
                            </div>
                            <br>
                            <br>
                        </div>
                    </form>
<br>
<br>

<script src="assets/js/bootstrap.js"></script>
<script>
    const passwordInput = document.getElementById('txtPassword');
    const toggleButton = document.getElementById('toggleBtn');
    const eyeIcon = document.getElementById('eyeIcon');

    toggleButton.addEventListener('click', () => {
        // Comprobamos si el tipo actual es password
        const isPassword = passwordInput.type === 'txtPassword';

        // Cambiamos el tipo de input
        passwordInput.type = isPassword ? 'text' : 'txtPassword';

        // Alternamos las clases de Bootstrap Icons usando classList.toggle
        eyeIcon.classList.toggle('bi-eye', !isPassword);
        eyeIcon.classList.toggle('bi-eye-slash', isPassword);
    });
</script>
</body>
    </main>

</div>
</html>