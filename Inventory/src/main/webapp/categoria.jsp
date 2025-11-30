<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<title>Categorías - Sistema de Inventario</title>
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
		<div class="header-main">Gestión de Categorías</div>

		<div class="container mt-4">
			<div class="d-flex justify-content-between align-items-center mb-3">
				<h4 class="mb-0">Lista de Categorías</h4>
				<button class="btn btn-primary" data-bs-toggle="modal"
					data-bs-target="#modalCategoria">
					<i class="bi bi-plus-circle"></i> Nueva Categoría
				</button>
			</div>

			<div class="row mb-3">
				<div class="col-md-4">
					<select id="filtroEstado" class="form-select">
						<option value="todos">Mostrar: Todas</option>
						<option value="activo">Activas</option>
						<option value="inactivo">Inactivas</option>
					</select>
				</div>
				<div class="col-md-8">
					<input type="text" id="buscarNombre" class="form-control"
						placeholder="Buscar por nombre">
				</div>
			</div>

			<div class="table-responsive">
				<table class="table table-bordered table-hover align-middle"
					id="tablaCategorias">

					<thead class="table-light">
						<tr>
							<th>Nombre</th>
							<th>Detalle</th>
							<th>Usuario</th>
							<th>Fecha de registro</th>
							<th class="text-center">Editar</th>
							<th class="text-center">Estado</th>
						</tr>
					</thead>

					<tbody>
					</tbody>
				</table>

				<div class="d-flex justify-content-end mb-3">
					<button class="btn btn-success me-2" id="exportCategoriasExcelBtn">
						<i class="bi bi-file-earmark-excel"></i> Exportar a Excel
					</button>
					<button class="btn btn-danger" id="exportCategoriasPdfBtn">
						<i class="bi bi-file-earmark-pdf"></i> Exportar a PDF
					</button>
				</div>
			</div>
		</div>


		<div class="modal fade" id="modalCategoria" tabindex="-1"
			aria-labelledby="modalCategoriaLabel" aria-hidden="true">
			<div class="modal-dialog">
				<div class="modal-content">
					<div class="modal-header">
						<h5 class="modal-title" id="modalCategoriaLabel">Agregar
							Nueva Categoría</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Cerrar"></button>
					</div>
					<div class="modal-body">
						<form id="formCategoria">
							<div class="mb-3">
								<label for="nombreCategoria" class="form-label">Nombre
									de la Categoría</label> 
								<input type="text" class="form-control"
									id="nombreCategoria" name="nombreCategoria" required>
									
								<label for="detalleCategoria" class="form-label mt-2">Detalle
									</label> 
								<input type="text" class="form-control"
									id="detalleCategoria" name="detalleCategoria">
								
								<input type="hidden" id="usuarioRegistroCategoria" value="admin">
							</div>
						</form>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Cancelar</button>
						<button type="submit" form="formCategoria" class="btn btn-primary">Guardar</button>
					</div>
				</div>
			</div>
		</div>

		<div class="modal fade" id="modalEditarCategoria" tabindex="-1"
			aria-labelledby="modalEditarCategoriaLabel" aria-hidden="true">
			<div class="modal-dialog">
				<div class="modal-content">
					<div class="modal-header">
						<h5 class="modal-title" id="modalEditarCategoriaLabel">Editar
							Categoría</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Cerrar"></button>
					</div>
					<div class="modal-body">
						<form id="formEditarCategoria">
							<input type="hidden" data-id="">
							<div class="mb-3">
								<label for="editarNombreCategoria" class="form-label">Nombre
									de la Categoría</label> 
								<input type="text" class="form-control"
									id="editarNombreCategoria" name="editarNombreCategoria"
									required>
									
								<label for="editarDetalleCategoria" class="form-label mt-2">Detalle
									</label> 
								<input type="text" class="form-control"
									id="editarDetalleCategoria" name="editarDetalleCategoria">
							</div>
						</form>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-secondary"
							data-bs-dismiss="modal">Cancelar</button>
						<button type="submit" form="formEditarCategoria"
							class="btn btn-primary">Actualizar</button>
					</div>
				</div>
			</div>
		</div>

		<script
			src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
		<script src="js/funciones.js"></script>
		
		<footer class="mt-4">
			<jsp:include page="includes/footer.jsp"></jsp:include>
		</footer>
	</div>

</body>
</html>