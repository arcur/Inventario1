<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>registro de salidas - ElectroMax</title>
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
		<div class="header-main">Registro de salidas</div>


		<div class="container mt-4">
			<!-- Título -->
			<h3 class="mb-4 text-dark fw-bold">Historial de Salidas</h3>

			<!-- Filtros -->
			<div class="row mb-3">
				<div class="col-md-3">
					<select class="form-select">
						<option selected>Filtrar por Vendedor</option>
						<option>Admin</option>
						<option>Yanina</option>
					</select>
				</div>
				<div class="col-md-3">
					<select class="form-select">
						<option selected>Mostrar: Todos</option>
						<option>Boletas</option>
						<option>Facturas</option>
					</select>
				</div>
				<div class="col-md-3">
					<input type="date" class="form-control">
				</div>
				<div class="col-md-3">
					<input type="text" class="form-control"
						placeholder="Buscar cliente o N° comprobante">
				</div>
			</div>

			<!-- Tabla -->
			<div class="table-responsive">
				<table class="table table-bordered align-middle">
					<thead class="table-light">
						<tr>
							<th>N° Comprobante</th>
							<th>Fecha</th>
							<th>Cliente</th>
							<th>Vendedor</th>
							<th>Productos</th>
							<th>Total (S/)</th>
							<th>Acciones</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Boleta B001-0001</td>
							<td>29-09-2025 15:45</td>
							<td>Juan Pérez (DNI: 12345678)</td>
							<td>Yanina</td>
							<td>2</td>
							<td>S/ 580.00</td>
							<td>
								<button class="btn btn-sm btn-primary">
									<i class="bi bi-eye"></i> Ver
								</button>
								<button class="btn btn-sm btn-danger">
									<i class="bi bi-file-earmark-pdf"></i> PDF
								</button>
							</td>
						</tr>
						<tr>
							<td>Factura F001-0002</td>
							<td>29-09-2025 16:20</td>
							<td>Empresa ABC (RUC: 20123456789)</td>
							<td>Admin</td>
							<td>5</td>
							<td>S/ 2,350.00</td>
							<td>
								<button class="btn btn-sm btn-primary">
									<i class="bi bi-eye"></i> Ver
								</button>
								<button class="btn btn-sm btn-danger">
									<i class="bi bi-file-earmark-pdf"></i> PDF
								</button>
							</td>
						</tr>
					</tbody>

				</table>
			</div>

			<!-- Botones Exportar -->
			<div class="mt-3">
				<button class="btn btn-success">
					<i class="bi bi-file-earmark-excel"></i> Exportar a Excel
				</button>
				<button class="btn btn-danger">
					<i class="bi bi-file-earmark-pdf"></i> Exportar a PDF
				</button>
			</div>
		</div>

		<!-- Modal Detalle Boleta -->
		<div class="modal fade" id="detalleModal" tabindex="-1"
			aria-labelledby="detalleModalLabel" aria-hidden="true">
			<div class="modal-dialog modal-lg">
				<div class="modal-content">

					<!-- Encabezado -->
					<div class="modal-header bg-dark text-white">
						<h5 class="modal-title" id="detalleModalLabel">Detalle de
							Boleta B001-0001</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal"></button>
					</div>

					<!-- Cuerpo -->
					<div class="modal-body">
						<p>
							<strong>Cliente:</strong> Juan Pérez (DNI: 12345678)
						</p>
						<p>
							<strong>Vendedor:</strong> Yanina
						</p>
						<p>
							<strong>Fecha:</strong> 29-09-2025 15:45
						</p>

						<!-- Tabla productos -->
						<div class="table-responsive">
							<table class="table table-bordered align-middle">
								<thead class="table-light">
									<tr>
										<th>Producto</th>
										<th>Cantidad</th>
										<th>Precio Unitario</th>
										<th>Subtotal</th>
									</tr>
								</thead>
								<tbody>
									<tr>
										<td>Boleta B001-0001</td>
										<td>29-09-2025 15:45</td>
										<td>Juan Pérez (DNI: 12345678)</td>
										<td>Yanina</td>
										<td>2</td>
										<td>S/ 580.00</td>
										<td>
											<button class="btn btn-sm btn-primary">
												<i class="bi bi-eye"></i> Ver
											</button>
											<button class="btn btn-sm btn-danger">
												<i class="bi bi-file-earmark-pdf"></i> PDF
											</button>
										</td>
									</tr>
									<tr>
										<td>Factura F001-0002</td>
										<td>29-09-2025 16:20</td>
										<td>Empresa ABC (RUC: 20123456789)</td>
										<td>Admin</td>
										<td>5</td>
										<td>S/ 2,350.00</td>
										<td>
											<button class="btn btn-sm btn-primary">
												<i class="bi bi-eye"></i> Ver
											</button>
											<button class="btn btn-sm btn-danger">
												<i class="bi bi-file-earmark-pdf"></i> PDF
											</button>
										</td>
									</tr>
								</tbody>
								<tfoot>
									<tr class="fw-bold">
										<td colspan="3" class="text-end">Total</td>
										<td>S/ 2,350.00</td>
									</tr>
								</tfoot>
							</table>
						</div>
					</div>

					<!-- Footer -->
					<div class="modal-footer">
						<button class="btn btn-danger">
							<i class="bi bi-file-earmark-pdf"></i> Exportar PDF
						</button>
						<button class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
					</div>

				</div>
			</div>
		</div>






	</div>

</body>
</html>