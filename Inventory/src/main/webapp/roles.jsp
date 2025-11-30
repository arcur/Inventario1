<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Roles - ElectroMax</title>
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
		<div class="header-main">Gestion de roles</div>


		<div class="container mt-4">
			<h4 class="mb-0">Lista de Roles</h4>

			<!-- Botón agregar -->
			<div class="mb-4 text-end">
				<button class="btn btn-primary" data-bs-toggle="modal"
					data-bs-target="#nuevoRolModal">
					<i class="bi bi-plus-circle"></i> Nuevo Rol
				</button>
			</div>


			<div class="d-flex align-items-center gap-5">
				<!-- Filtro por estado -->
				<select class="form-select">
					<option value="todos">Todos</option>
					<option value="activos">Activos</option>
					<option value="inactivos">Inactivos</option>
				</select>

				<!-- Buscador -->
				<div class="input-group">
					<span class="input-group-text"><i class="bi bi-search"></i></span>
					<input type="text" class="form-control" placeholder="Buscar rol...">
				</div>
			</div>

			<!--  añade espacio entre filtros y la tabla -->

			<div class="row mb-5"></div>


			<!-- Tabla de roles -->
			<div class="table-responsive">
				<table class="table table-bordered align-middle">
					<thead class="table-light">
						<tr>
							<th>Nombre</th>
							<th>Permisos</th>
							<th>Editar</th>
							<th>Usuario</th>
							<th>Fecha</th>
							<th>Estado</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Administrador</td>
							<td>Clientes, Productos, Facturación, Reportes,
								Configuración</td>
							<td>
								<!-- Botón Editar -->
								<button class="btn btn-sm btn-warning btn-editar" data-id="1"
									data-nombre="Vendedor"
									data-permisos='["clientes","facturacion"]' data-estado="activo"
									data-bs-toggle="modal" data-bs-target="#editarRolModal">
									<i class="bi bi-pencil-square"></i> Editar
								</button>
							</td>
							<td>Admin</td>
							<td>30-09-2025</td>
							<td><span class="badge bg-success">Activo</span></td>
						</tr>
						<tr>
							<td>Vendedor</td>
							<td>Clientes, Facturación</td>
							<td>
								<!-- Botón Editar -->
								<button class="btn btn-sm btn-warning btn-editar" data-id="1"
									data-nombre="Vendedor"
									data-permisos='["clientes","facturacion"]' data-estado="activo"
									data-bs-toggle="modal" data-bs-target="#editarRolModal">
									<i class="bi bi-pencil-square"></i> Editar
								</button>
							</td>
							<td>Admin</td>
							<td>30-09-2025</td>
							<td><span class="badge bg-secondary">Inactivo</span></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>

		<!-- Modal Nuevo Rol -->
		<div class="modal fade" id="nuevoRolModal" tabindex="-1"
			aria-hidden="true">
			<div class="modal-dialog modal-lg">
				<div class="modal-content">

					<div class="modal-header bg text-dark">
						<h5 class="modal-title">Crear Nuevo Rol</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal"></button>
					</div>

					<div class="modal-body">
						<form>
							<!-- Nombre del rol -->
							<div class="mb-3">
								<label class="form-label">Nombre del Rol</label> <input
									type="text" class="form-control"
									placeholder="Ej: Administrador, Vendedor">
							</div>

							<!-- Permisos -->
							<div class="mb-3">
								<label class="form-label">Permisos</label>
								<div class="row">

									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permPrincipal"> <label class="form-check-label"
												for="permPrincipal">Principal</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permClientes"> <label class="form-check-label"
												for="permClientes">Clientes</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permCategorias"> <label class="form-check-label"
												for="permCategorias">Categorias</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permProductos"> <label class="form-check-label"
												for="permProductos">Productos</label>
										</div>

									</div>



									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permProveedores"> <label
												class="form-check-label" for="permProveedores">Proveedores</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permEntradas"> <label class="form-check-label"
												for="permEntradas">Entradas</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permSalidas"> <label class="form-check-label"
												for="permSalidas">Salidas</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permFacturacion"> <label
												class="form-check-label" for="permFacturacion">Facturacion</label>
										</div>


									</div>
									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permRoles"> <label class="form-check-label"
												for="permRoles">Roles</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permUsuarios"> <label class="form-check-label"
												for="permUsuarios">Usuarios</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permReportes"> <label class="form-check-label"
												for="permReportes">Reportes</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permConfiguracion"> <label
												class="form-check-label" for="permConfiguracion">Configuracion</label>
										</div>
									</div>

								</div>
							</div>

							<!-- Estado -->
							<div class="mb-3">
								<label class="form-label">Estado</label> <select
									class="form-select">
									<option>Activo</option>
									<option>Inactivo</option>
								</select>
							</div>
						</form>
					</div>

					<div class="modal-footer">
						<button class="btn btn-success">Guardar</button>
						<button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
					</div>
				</div>
			</div>
		</div>


		<!-- Modal Editar Rol -->
		<div class="modal fade" id="editarRolModal" tabindex="-1"
			aria-labelledby="editarRolLabel" aria-hidden="true">
			<div class="modal-dialog modal-lg">
				<div class="modal-content">

					<!-- Encabezado -->
					<div class="modal-header bg-dark text-white">
						<h5 class="modal-title" id="editarRolLabel">
							<i class="bi bi-pencil-square"></i> Editar Rol
						</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal" aria-label="Cerrar"></button>
					</div>

					<!-- Cuerpo -->
					<div class="modal-body">
						<form id="formEditarRol">

							<!-- Nombre del rol -->
							<div class="mb-3">
								<label for="nombreRolEditar" class="form-label fw-bold">Nombre
									del Rol</label> <input type="text" class="form-control"
									id="nombreRolEditar" value="Vendedor">
							</div>

							<!-- Permisos (checkboxes) -->
							<div class="mb-3">
								<label class="form-label fw-bold">Permisos</label>
								<div class="row">

									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permPrincipalEditar"> <label
												class="form-check-label" for="permPrincipalEditar">Principal</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permClientesEditar"> <label
												class="form-check-label" for="permClientesEditar">Clientes</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permCategoriasEditar"> <label
												class="form-check-label" for="permCategoriasEditar">Categorias</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permProductosEditar"> <label
												class="form-check-label" for="permProductosEditar">Productos</label>
										</div>

									</div>



									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permProveedoresEditar"> <label
												class="form-check-label" for="permProveedoresEditar">Proveedores</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permEntradasEditar"> <label
												class="form-check-label" for="permEntradasEditar">Entradas</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permSalidasEditar"> <label
												class="form-check-label" for="permSalidasEditar">Salidas</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permFacturacionEditar"> <label
												class="form-check-label" for="permFacturacionEditar">Facturacion</label>
										</div>


									</div>
									<div class="col-md-4">
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permRolesEditar"> <label
												class="form-check-label" for="permRolesEditar">Roles</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permUsuariosEditar"> <label
												class="form-check-label" for="permUsuariosEditar">Usuarios</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permReportesEditar"> <label
												class="form-check-label" for="permReportesEditar">Reportes</label>
										</div>
										<div class="form-check">
											<input class="form-check-input" type="checkbox"
												id="permConfiguracionEditar"> <label
												class="form-check-label" for="permConfiguracionEditar">Configuracion</label>
										</div>
									</div>





								</div>
							</div>

							<!-- Estado -->
							<div class="mb-3">
								<label for="estadoRolEditar" class="form-label fw-bold">Estado</label>
								<select class="form-select" id="estadoRolEditar">
									<option value="activo" selected>Activo</option>
									<option value="inactivo">Inactivo</option>
								</select>
							</div>

						</form>
					</div>

					<!-- Footer -->
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Cancelar</button>
						<button type="submit" form="formEditarRol" class="btn btn-primary">
							<i class="bi bi-save"></i> Guardar Cambios
						</button>
					</div>
				</div>
			</div>
		</div>


	</div>

	<!-- Footer -->
	<footer class="mt-4">
		<jsp:include page="includes/footer.jsp"></jsp:include>
	</footer>

</body>
</html>


