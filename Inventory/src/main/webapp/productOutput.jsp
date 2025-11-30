<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>salidas</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">

</head>
<body>
<!-- Menú lateral -->
	<jsp:include page="includes/menu.jsp"></jsp:include>
	
	<div class="content">
		<div class="header-main">Gestión de Salidas</div>
	<div class="container mt-4">
			<div class="d-flex justify-content-between align-items-center mb-3">
				<h4 class="mb-0">Historial de Salidas</h4>
				<button class="btn btn-primary" data-bs-toggle="modal"
					data-bs-target="#modalRegistrarSalida">
					<i class="bi bi-box-arrow-up"></i> Registrar Salida
				</button>
			</div>

			<div class="row mb-3">
				<div class="col-md-3">
					<select id="filtroCategoria" class="form-select">
						<option value="todas">Todas las categorías</option>
						<option value="alimentos">Alimentos</option>
						<option value="bebidas">Bebidas</option>
						<option value="electrodomesticos">Electrodomésticos</option>
					</select>
				</div>
				<div class="col-md-3">
					<select id="filtroProducto" class="form-select">
						<option value="todos">Todos los productos</option>
						<option value="activo">A-Z</option>
						<option value="inactivo">Z-A</option>
					</select>
				</div>
				<div class="col-md-4">
					<input type="text" id="buscarNombre" class="form-control"
						placeholder="Buscar por nombre">
				</div>
				<div class="col-md-2">
					<button class="btn btn-outline-secondary w-100">
						<i class="bi bi-search"></i> Buscar
					</button>
				</div>
			</div>

			<div class="table-responsive">
				<table class="table table-bordered table-hover align-middle"
					id="tablaSalidas">
					<thead class="table-light">
						<tr>
							<th>ID Salida</th>
							<th>Producto</th>
							<th>Cantidad de Salida</th>
							<th>Precio de Venta</th>
							<th>Cliente</th>
							<th>Fecha de Salida</th>
							<th>Nota</th>
							<th class="text-center">Acciones</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>SAL-001</td>
							<td>Arroz Blanco</td>
							<td>15</td>
							<td>27.00</td>
							<td>Carlos Perez</td>
							<td>16-08-2025</td>
							<td>Venta al por menor</td>
							<td class="text-center">
								<button class="btn btn-sm btn-info text-white">
									<i class="bi bi-eye"></i>
								</button>
							</td>
						</tr>
						<tr>
							<td>SAL-002</td>
							<td>Televisor 55"</td>
							<td>1</td>
							<td>1200.00</td>
							<td>Juana Ramírez</td>
							<td>17-08-2025</td>
							<td>Venta a domicilio</td>
							<td class="text-center">
								<button class="btn btn-sm btn-info text-white">
									<i class="bi bi-eye"></i>
								</button>
							</td>
						</tr>
					</tbody>
				</table>

				<div class="d-flex justify-content-end mb-3">
					<button class="btn btn-success me-2">
						<i class="bi bi-file-earmark-excel"></i> Exportar a Excel
					</button>
					<button class="btn btn-danger">
						<i class="bi bi-file-earmark-pdf"></i> Exportar a PDF
					</button>
				</div>
			</div>
		</div>

		<footer class="mt-4">
			<jsp:include page="includes/footer.jsp"></jsp:include>
		</footer>
	</div>

	<div class="modal fade" id="modalRegistrarSalida" tabindex="-1"
		aria-labelledby="modalRegistrarSalidaLabel" aria-hidden="true">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="modalRegistrarSalidaLabel">Registrar
						Salida de Producto</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Cerrar"></button>
				</div>

				<div class="modal-body">
					<form id="formRegistrarSalida">
						<div class="row g-3">
							<div class="col-md-6">
								<label for="producto" class="form-label">Producto</label> <select
									id="producto" name="producto" class="form-select" required>
									<option value="">Selecciona un producto</option>
									<option value="arroz">Arroz Blanco</option>
									<option value="televisor">Televisor 55"</option>
									<option value="refresco">Refresco</option>
								</select>
							</div>

							<div class="col-md-6">
								<label for="cantidad" class="form-label">Cantidad</label> <input
									type="number" id="cantidad" name="cantidad"
									class="form-control" placeholder="0" required>
							</div>

							<div class="col-md-6">
								<label for="cliente" class="form-label">Cliente</label> <input
									type="text" id="cliente" name="cliente" class="form-control"
									placeholder="Nombre del cliente" required>
							</div>

							<div class="col-md-6">
								<label for="fechaSalida" class="form-label">Fecha de
									Salida</label> <input type="date" id="fechaSalida"
									name="fechaSalida" class="form-control" required>
							</div>

							<div class="col-md-12">
								<label for="nota" class="form-label">Nota</label> <textarea
									id="nota" name="nota" class="form-control"
									placeholder="Observaciones de la venta"></textarea>
							</div>
						</div>
					</form>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Cerrar</button>
					<button type="submit" form="formRegistrarSalida"
						class="btn btn-success">Registrar Salida</button>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="js/funciones.js"></script>
</body>
</html>