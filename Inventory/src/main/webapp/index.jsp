<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>

<html lang="es">

<head>
<meta charset="UTF-8">
<title>Pagina Principal - ElectroMax</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<!-- Añade estilos de BootStrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<!-- Añade iconos -->
<link href="css/menu.css" rel="stylesheet" >
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<!-- Ayuda al manejo de graficos y dashboard en la pagina principal -->
</head>

<body>
	<!-- Menú lateral de opciones -->
	<jsp:include page="includes/menu.jsp"></jsp:include>

	<!-- Contenido principal -->
	<div class="content">

		<div class="header-main text-center py-3">
			<!-- Imagen / logo -->
			<img src="img/logo.png" alt="Logo" class="mb-2"
				style="max-height: 100px; border-radius: 50%; object-fit: cover;">

			<!-- Título -->
			<h2 class="fw-bold">ElectroMax</h2>

			<!-- Eslogan -->
			<p class="fst-italic text-white">"Tecnología y control a tu
				alcance"</p>
		</div>

		<!--  -->
		<div class="container mt-4">
			<!-- Mensaje de Bienvenida -->
			<div class="text-center mb-4">
				<h3>Bienvenido al Sistema de Inventario</h3>
				<p class="text-muted">Gestiona tus productos, categorías,
					proveedores y más de manera eficiente.</p>
			</div>

			<!-- Tarjetas de resumen -->
			<div class="row g-3 mb-4">
				<!-- Card de informacion 1 -->
				<div class="col-md-3">
					<div class="card shadow-sm text-center p-3">
						<i class="bi bi-box-seam fs-1 text-primary"></i>
						<!-- Icono de caja -->
						<h5 class="mt-2">150</h5>
						<p class="text-muted mb-0">Productos</p>
					</div>
				</div>
				<!-- Card de informacion 2 -->
				<div class="col-md-3">
					<div class="card shadow-sm text-center p-3">
						<!-- Icono de lista -->
						<i class="bi bi-list-ul fs-1 text-success"></i>
						<h5 class="mt-2">12</h5>
						<p class="text-muted mb-0">Categorías</p>
					</div>
				</div>
				<!-- Card de informacion 3 -->
				<div class="col-md-3">
					<div class="card shadow-sm text-center p-3">
						<i class="bi bi-truck fs-1 text-warning"></i>
						<h5 class="mt-2">8</h5>
						<p class="text-muted mb-0">Proveedores</p>
					</div>
				</div>
				<!-- Card de informacion 4 -->
				<div class="col-md-3">
					<div class="card shadow-sm text-center p-3">
						<i class="bi bi-exclamation-triangle fs-1 text-danger"></i>
						<h5 class="mt-2">5</h5>
						<p class="text-muted mb-0">Stock bajo</p>
					</div>
				</div>
			</div>

			<!-- Gráficos Estadisticos-->
			<div class="row g-3">
				<!-- Graficos de barras -->
				<div class="col-md-6">
					<div class="card shadow-sm p-3">
						<h6 class="text-center">Productos por Categoría</h6>
						<canvas id="graficoCategorias"></canvas>
					</div>
				</div>
				<!-- Grafico circular -->
				<div class="col-md-6">
					<div class="card shadow-sm p-3">
						<h6 class="text-center">Estado de Productos</h6>
						<canvas id="graficoEstado"></canvas>
					</div>
				</div>
			</div>

			<!-- Notificaciones de alerta -->
			<div class="card shadow-sm p-3 mt-4">
				<h6>Notificaciones</h6>
				<ul class="list-group list-group-flush">
					<li class="list-group-item">⚠️ Producto "Teclado gamer" con
						stock bajo.</li>
					<li class="list-group-item">🚚 Proveedor
						"ElectroParts"inactivo.</li>
					<li class="list-group-item">📦 2 categorías sin
						productosactivos.</li>
					<li class="list-group-item">📦 3 categorías con sobrestock.</li>
				</ul>
			</div>

		</div>
		<footer class="mt-4">
			<jsp:include page="includes/footer.jsp"></jsp:include>
		</footer>

	</div>

	<!-- Script para obetener dinamismo en los graficos-->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<script>
		/*Graficos de la pantalla principal */

		// Gráfico de Productos por Categoría
		new Chart(document.getElementById('graficoCategorias'), {
			type : 'bar',
			data : {
				labels : [ 'Electrodomésticos', 'Alimentos', 'Ropa', 'Otros' ],
				datasets : [ {
					label : 'Cantidad',
					data : [ 120, 80, 50, 100 ],
					backgroundColor : [ '#0d6efd', '#198754', '#ffc107',
							'#dc3545' ]
				} ]
			}
		});

		// Gráfico Estado de Productos
		new Chart(document.getElementById('graficoEstado'), {
			type : 'doughnut',
			data : {
				labels : [ 'Activos', 'Inactivos' ],
				datasets : [ {
					data : [ 300, 50 ],
					backgroundColor : [ '#198754', '#6c757d' ]
				} ]
			}
		});
	</script>
</body>
</html>




