<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">


<title>Facturación - ElectroMax</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">
</head>
<body>
	<jsp:include page="includes/menu.jsp"></jsp:include>
	
	<div class="content">
		<div class="header-main">Facturación</div>
		
		<div class="container mt-4">
			<div class="card shadow-sm">
				<div class="card-header bg-primary text-white">
					<h5 class="mb-0">Nueva Factura</h5>
				</div>
				<div class="card-body">
					<form id="billingForm">
						<div class="row mb-4">
							<div class="col-md-6">
								<label for="customerName" class="form-label">Cliente</label>
								<input type="text" class="form-control" id="customerName" placeholder="Nombre del cliente" required>
							</div>
							<div class="col-md-6">
								<label for="invoiceNumber" class="form-label">N° de Factura</label>
								<input type="text" class="form-control" id="invoiceNumber" value="AUTOGENERADO" disabled>
							</div>
						</div>

						<hr>

						<h5 class="mb-3">Detalle de Productos</h5>
						<div class="table-responsive">
							<table class="table table-bordered align-middle" id="productsTable">
								<thead class="table-light">
									<tr>
										<th>Producto</th>
										<th style="width: 150px;">Cantidad</th>
										<th style="width: 150px;">Precio Unit.</th>
										<th>Subtotal</th>
										<th style="width: 80px;">Acciones</th>
									</tr>
								</thead>
								<tbody>
									<tr>
										<td>
											<select class="form-select" required>
												<option value="">Selecciona un producto</option>
												<option value="1">Laptop Gamer</option>
												<option value="2">Teclado Mecánico</option>
												<option value="3">Mouse Inalámbrico</option>
											</select>
										</td>
										<td><input type="number" class="form-control" value="1" min="1" required></td>
										<td><input type="number" class="form-control" value="1200.00" disabled></td>
										<td><input type="text" class="form-control" value="1200.00" disabled></td>
										<td>
											<button class="btn btn-danger btn-sm" type="button"><i class="bi bi-trash"></i></button>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
						<div class="text-end mb-4">
							<button class="btn btn-outline-primary" type="button" id="addProductBtn">
								<i class="bi bi-plus-circle"></i> Agregar Producto
							</button>
						</div>

						<hr>

						<div class="row justify-content-end">
							<div class="col-md-4">
								<div class="d-flex justify-content-between mb-2">
									<strong>Subtotal:</strong>
									<span>$1200.00</span>
								</div>
								<div class="d-flex justify-content-between mb-2">
									<strong>Impuestos (IGV 18%):</strong>
									<span>$216.00</span>
								</div>
								<div class="d-flex justify-content-between fs-5">
									<strong>Total:</strong>
									<span>$1416.00</span>
								</div>
							</div>
						</div>
						
						<div class="mt-4 text-end">
							<button type="submit" class="btn btn-success me-2"><i class="bi bi-receipt-cutoff"></i> Generar Factura</button>
							<button type="button" class="btn btn-secondary"><i class="bi bi-x-circle"></i> Cancelar</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
	
		<!-- Scripts -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<script src="js/facturacion.js"></script>
</body>
</html>