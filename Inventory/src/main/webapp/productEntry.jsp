<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Productos - ElectroMax</title>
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

	<!-- Contenido principal -->
	<div class="content">
		<div class="header-main">Gestión de Existencias</div>

		<div class="container-fluid mt-4">
			<!-- Encabezado -->
			<div class="d-flex justify-content-between align-items-center mb-4">
				<h4 class="mb-0">Lista de Existencias</h4>
				<button class="btn btn-primary" data-bs-toggle="modal"
					data-bs-target="#modalAgregarExistencia">
					<i class="bi bi-plus-circle"></i> Agregar existencia
				</button>
			</div>

			<!-- Filtro y Buscador -->
			<div class="row mb-5">
				<div class="col-md-2">
					<select id="filtroCategoria" class="form-select">
						<option value="todas">Todas las categorias</option>
						<option value="alimentos">Teclados</option>
						<option value="bebidas">Parlantes</option>
						<option value="electrodomesticos">Calculadoras</option>
					</select>
				</div>
				<div class="col-md-2">
					<select id="filtroProducto" class="form-select">
						<option value="todos">Todos los productos</option>
						<option value="activo">A-Z</option>
						<option value="inactivo">Z-A</option>
					</select>
				</div>
				<div class="col-md-2">
					<input type="text" id="buscarSku" class="form-control"
						placeholder="Buscar SKU">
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

			<!-- Tabla -->
			
			<div class="table-responsive">
				<table class="table table-bordered table-hover align-middle tabla-espaciada"
					id="tablaProductos">
					<thead class="table-light">
						<tr>
							<th>SKU</th>
							<th>Producto</th>
							<th>Categoría</th>
							<th>Proveedor</th>
							<th>Existencia Inicial</th>
							<th>Existencia Actual</th>
							<th>Stock</th>
							<th>Precio de compra</th>
							<th>Precio de venta</th>
							<th>Recepcion</th>
							<th>Fecha de entrada</th>
							<th>Agregar</th>
							<th class="text-center">Editar</th>
							<th class="text-center">Estado</th>
					</thead>
					<tbody>
						<tr>
							<td>221845</td>
							<td>Parlante chach</td>
							<td>Parlante</td>
							<td>Parlantes SAC</td>
							<td>50</td>
							<td>20</td>
							<td>Bajo</td>
							<td>250.00</td>
							<td>270.00</td>
							<td>kevin Flores</td>
							<td>16-08-2025</td>
							<!-- Botón Agregar -->
							<td class="text-center">
								<button class="btn btn-sm btn-success" data-bs-toggle="modal"
									data-bs-target="#modalActualizarCantidad">
									<i class="bi bi-plus-circle"></i>
								</button>
							</td>
							<!-- Botón Editar -->
							<td>
								<button class="btn btn-sm btn-primary" data-bs-toggle="modal"
									data-bs-target="#modalActualizarInventario">
									<i class="bi bi-pencil"></i>
								</button>
							</td>
							<td class="text-center">
                                <span class="badge bg-secondary">Inactivo</span>
                                <button class="btn btn-sm btn-outline-success ms-2">
                                    <i class="bi bi-check-circle"></i> Activar
                                </button>
                            </td>
						</tr>
						<tr>
						<td>221845</td>
							<td>Usb lorem</td>
							<td>Usb</td>
							<td>Distribuidora Electro S.A.C.</td>
							<td>50</td>
							<td>20</td>
							<td>Bajo</td>
							<td>25.00</td>
							<td>27.00</td>
							<td>kevin Flores</td>
							<td>16-08-2025</td>
							<!-- Botón Agregar -->
							<td class="text-center">
								<button class="btn btn-sm btn-success" data-bs-toggle="modal"
									data-bs-target="#modalActualizarCantidad">
									<i class="bi bi-plus-circle"></i>
								</button>
							</td>
							<!-- Botón Editar -->
							<td>
								<button class="btn btn-sm btn-primary" data-bs-toggle="modal"
									data-bs-target="#modalActualizarInventario">
									<i class="bi bi-pencil"></i>
								</button>
							</td>
							<td class="text-center">
                                <span class="badge bg-secondary">Inactivo</span>
                                <button class="btn btn-sm btn-outline-success ms-2">
                                    <i class="bi bi-check-circle"></i> Activar
                                </button>
                            </td>
						</tr>

						<tr>
						<td>221845</td>
							<td>Camara</td>
							<td>Camaras</td>
							<td>WebCam Peru</td>
							<td>50</td>
							<td>20</td>
							<td>Bajo</td>
							<td>25.00</td>
							<td>27.00</td>
							<td>kevin Flores</td>
							<td>16-08-2025</td>
							<!-- Botón Agregar -->
							<td class="text-center">
								<button class="btn btn-sm btn-success" data-bs-toggle="modal"
									data-bs-target="#modalActualizarCantidad">
									<i class="bi bi-plus-circle"></i>
								</button>
							</td>
							<!-- Botón Editar -->
							<td>
								<button class="btn btn-sm btn-primary" data-bs-toggle="modal"
									data-bs-target="#modalActualizarInventario">
									<i class="bi bi-pencil"></i>
								</button>
							</td>
							<td class="text-center">
                                <span class="badge bg-secondary">Inactivo</span>
                                <button class="btn btn-sm btn-outline-success ms-2">
                                    <i class="bi bi-check-circle"></i> Activar
                                </button>
                            </td>
						</tr>

						<tr>
						<td>221845</td>
							<td>Teclado gamer</td>
							<td>Teclados</td>
							<td>Peru Import S.A.C.</td>
							<td>50</td>
							<td>20</td>
							<td>Bajo</td>
							<td>25.00</td>
							<td>27.00</td>
							<td>kevin Flores</td>
							<td>16-08-2025</td>
							<!-- Botón Agregar -->
							<td class="text-center">
								<button class="btn btn-sm btn-success" data-bs-toggle="modal"
									data-bs-target="#modalActualizarCantidad">
									<i class="bi bi-plus-circle"></i>
								</button>
							</td>
							<!-- Botón Editar -->
							<td>
								<button class="btn btn-sm btn-primary" data-bs-toggle="modal"
									data-bs-target="#modalActualizarInventario">
									<i class="bi bi-pencil"></i>
								</button>
							</td>
							<td class="text-center">
                                <span class="badge bg-secondary">Inactivo</span>
                                <button class="btn btn-sm btn-outline-success ms-2">
                                    <i class="bi bi-check-circle"></i> Activar
                                </button>
                            </td>
						</tr>
					</tbody>
				</table>

				<!-- Botones de exportación -->
				<div class="d-flex justify-content-end mb-3">
					<button class="btn btn-success me-4">
						<i class="bi bi-file-earmark-excel"></i> Exportar a Excel
					</button>
					<button class="btn btn-danger">
						<i class="bi bi-file-earmark-pdf"></i> Exportar a PDF
					</button>
				</div>
			</div>
		</div>

		<!-- Footer -->
		<footer class="mt-4">
			<jsp:include page="includes/footer.jsp"></jsp:include>
		</footer>
	</div>



	<!-- Modal actualizar cantidad -->
	<div class="modal fade" id="modalActualizarCantidad" tabindex="-1"
		aria-labelledby="modalActualizarCantidadLabel" aria-hidden="true">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">

				<!-- Header -->
				<div class="modal-header">
					<h5 class="modal-title" id="modalActualizarCantidadLabel">Actualizar cantidad</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Cerrar"></button>
				</div>

				<!-- Body -->
				<div class="modal-body">
					<form id="formAgregarExistencia">
						<div class="row g-3">

							<!-- Categoría -->
							<div class="col-md-6">
								<label for="categoria" class="form-label">-/-</label> <select
									id="categoria" name="categoria" class="form-select" required>
									<option value="Agregar">Agregar</option>
									<option value="quitar">Descontar</option>
									
								</select>
							</div>

							<!-- Cantidad -->
							<div class="col-md-6">
								<label for="cantidad" class="form-label">Cantidad para actualizar</label> <input
									type="number" id="cantidad" name="cantidad"
									class="form-control" placeholder="0" required>
							</div>

						</div>
					</form>
				</div>

				<!-- Footer -->
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Cerrar</button>
					<button type="submit" form="formAgregarExistencia"
						class="btn btn-success">Agregar</button>
				</div>

			</div>
		</div>
	</div>
	
	
	<!-- Modal agregar cantidad-->
	<div class="modal fade" id="modalAgregarExistencia" tabindex="-1"
		aria-labelledby="modalAgregarExistenciaLabel" aria-hidden="true">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">

				<!-- Header -->
				<div class="modal-header">
					<h5 class="modal-title" id="modalAgregarExistenciaLabel">Agregar
						al Inventario</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Cerrar"></button>
				</div>

				<!-- Body -->
				<div class="modal-body">
					<form id="formAgregarExistencia">
						<div class="row g-3">

							<!-- Categoría -->
							<div class="col-md-6">
								<label for="sku" class="form-label">Sku</label> <input
									type="text" id="sku" name="sku" class="form-control"
									placeholder="SKU">
							</div>
							<div class="col-md-6">
								<label for="categoria" class="form-label">Categoría</label> <select
									id="categoria" name="categoria" class="form-select" required>
									<option value="">Selecciona una categoría</option>
									<option value="alimentos">Alimentos</option>
									<option value="bebidas">Bebidas</option>
									<option value="lacteos">Lácteos</option>
								</select>
							</div>

							<!-- Producto -->
							<div class="col-md-6">
								<label for="producto" class="form-label">Producto</label> <select
									id="producto" name="producto" class="form-select" required>
									<option value="">Selecciona un producto</option>
								</select>
							</div>

							<!-- Proveedor -->
							<div class="col-md-6">
								<label for="proveedor" class="form-label">Proveedor</label> <select
									id="proveedor" name="proveedor" class="form-select" required>
									<option value="">Selecciona un proveedor</option>
								</select>
							</div>
							
							<div class="col-md-6">
								<label for="existenciaInicial" class="form-label">Existencia Inicial</label> <input
									type="number" id="existenciaInicial" name="existenciaInicial"
									class="form-control" placeholder="0" required>
							</div>
							
							<div class="col-md-6">
								<label for="ExistenciaActual" class="form-label">Cantidad</label> <input
									type="number" id="ExistenciaActual" name="ExistenciaActual"
									class="form-control" placeholder="0" required>
							</div>
							
							<div class="col-md-6">
								<label for="stock" class="form-label">stock</label> <input
									type="number" id="stock" name="stock"
									class="form-control" placeholder="0" required>
							</div>
							
							

							<!-- Fecha -->
							<div class="col-md-6">
								<label for="fecha" class="form-label">Fecha</label> <input
									type="date" id="fecha" name="fecha" class="form-control"
									required>
							</div>

							<!-- Precio compra -->
							<div class="col-md-6">
								<label for="precioCompra" class="form-label">Precio de
									compra</label> <input type="number" id="precioCompra"
									name="precioCompra" class="form-control" placeholder="0.00"
									step="0.01" required>
							</div>

							<!-- Precio venta -->
							<div class="col-md-6">
								<label for="precioVenta" class="form-label">Precio de
									venta</label> <input type="number" id="precioVenta" name="precioVenta"
									class="form-control" placeholder="0.00" step="0.01" required>
							</div>
							
							

							<!-- Cantidad -->
							<div class="col-md-6">
								<label for="cantidad" class="form-label">Cantidad</label> <input
									type="number" id="cantidad" name="cantidad"
									class="form-control" placeholder="0" required>
							</div>

							<!-- Nota -->
							<div class="col-md-6">
								<label for="nota" class="form-label">Nota</label> <input
									type="text" id="nota" name="nota" class="form-control"
									placeholder="Observaciones">
							</div>
						</div>
					</form>
				</div>

				<!-- Footer -->
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Cerrar</button>
					<button type="submit" form="formAgregarExistencia"
						class="btn btn-success">Agregar</button>
				</div>

			</div>
		</div>
	</div>






	<!-- Modal Editar Producto -->
	<div class="modal fade" id="modalActualizarInventario" tabindex="-1"
		aria-labelledby="modalActualizarInventarioLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">

				<!-- Header -->
				<div class="modal-header">
					<h5 class="modal-title" id="modalActualizarInventarioLabel">Actualizar Inventario</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Cerrar"></button>
				</div>

				<!-- Body -->
				<div class="modal-body">
					<form id="formEditarProducto">
						<div class="row g-4">
						
						<div class="col-md-6">
								<label for="sku" class="form-label">SKU</label> <input
									type="text" id="sku" name="sku" class="form-control"
									placeholder="SKU">
							</div>
						
							<!-- Categoría -->
							<div class="col-md-6">
								<label for="categoria" class="form-label">Categoría</label> <select
									id="categoria" name="categoria" class="form-select" required>
									<option value="">Selecciona una categoría</option>
									<option value="alimentos">Alimentos</option>
									<option value="bebidas">Bebidas</option>
									<option value="lacteos">Lácteos</option>
								</select>
							</div>
							
							<!-- Producto -->
							<div class="col-md-6">
								<label for="producto" class="form-label">Producto</label> <select
									id="producto" name="producto" class="form-select" required>
									<option value="">Selecciona un producto</option>
								</select>
							</div>

							<!-- Proveedor -->
							<div class="col-md-6">
								<label for="proveedor" class="form-label">Proveedor</label> <select
									id="proveedor" name="proveedor" class="form-select" required>
									<option value="">Selecciona un proveedor</option>
								</select>
							</div>
							
							<!-- Fecha -->
							<div class="col-md-6">
								<label for="fecha" class="form-label">Fecha</label> <input
									type="date" id="fecha" name="fecha" class="form-control"
									required>
							</div>

							<!-- Precio compra -->
							<div class="col-md-6">
								<label for="precioCompra" class="form-label">Precio de
									compra</label> <input type="number" id="precioCompra"
									name="precioCompra" class="form-control" placeholder="0.00"
									step="0.01" required>
							</div>

							<!-- Precio venta -->
							<div class="col-md-6">
								<label for="precioVenta" class="form-label">Precio de
									venta</label> <input type="number" id="precioVenta" name="precioVenta"
									class="form-control" placeholder="0.00" step="0.01" required>
							</div>

							<!-- Cantidad -->
							<div class="col-md-6">
								<label for="cantidad" class="form-label">Cantidad</label> <input
									type="number" id="cantidad" name="cantidad"
									class="form-control" placeholder="0" required>
							</div>

							<!-- Nota -->
							<div class="col-md-6">
								<label for="nota" class="form-label">Nota</label> <input
									type="text" id="nota" name="nota" class="form-control"
									placeholder="Observaciones">
							</div>
							
							
							
							
						</div>
						
						
					</form>
				</div>

				<!-- Footer -->
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Cancelar</button>
					<button type="submit" form="formEditarProducto"
						class="btn btn-primary">Guardar Cambios</button>
				</div>

			</div>
		</div>
	</div>

	<!-- Scripts -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="js/funciones.js"></script>
</body>
</html>
