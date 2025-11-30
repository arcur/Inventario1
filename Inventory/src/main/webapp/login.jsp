<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<title>Inicio de sesion - ElectroMax</title>
<!-- Bootstrap desde CDN -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Estilos propios -->
<link href="css/styles.css" rel="stylesheet">
<script src="js/funciones.js"></script>
</head>

<body>

	 
        <div class="login-card">
            <!-- Nombre de la empresa y subtítulo -->
            <div class="text-center mb-4">
                <h1 class="empresa-nombre">ElectroMax</h1>
                <p class="empresa-subtitulo">Sistema de control de inventario</p>
            </div>
            <h2>Iniciar Sesión</h2>

            <!-- Formulario de Inicio de sesion -->
            <form action="LoginServlet" method="post">
                <div class="mb-3">
                    <label for="email" class="form-label">Usuario o Correo</label>
                    <input type="text" class="form-control" id="email" name="email"
                           placeholder="Ingrese su usuario">
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Contraseña</label>
                    <input type="password" class="form-control" id="password" name="password"
                           placeholder="Ingrese su contraseña">
                    <div class="form-check mt-2">
                        <input type="checkbox" class="form-check-input" id="mostrarPass"
                               onclick="togglePassword()">
                        <label class="form-check-label" for="mostrarPass">Mostrar contraseña</label>
                    </div>
                </div>

                <button type="submit" class="btn btn-login w-100">Ingresar</button>
            </form>

            <div class="text-center mt-3">
                <small>¿Olvidaste tu contraseña?</small>
            </div>
        </div>
    
</body>
</html>