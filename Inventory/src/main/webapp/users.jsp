<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Usuario" %>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<title>Usuarios - ElectroMax</title>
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
		<div class="header-main">Gestion de usuarios</div>

		<div class="container mt-4">
			<h4 class="mb-0">Lista de Usuarios</h4>

			<!-- Botón agregar -->
			<div class="mb-4 text-end">
				<button class="btn btn-primary" data-bs-toggle="modal"
					data-bs-target="#nuevoUsuarioModal">
					<i class="bi bi-plus-circle"></i> Nuevo Usuario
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
					<input type="text" class="form-control"
						placeholder="Buscar usuario...">
					<!-- Nombre -->
				</div>
			</div>

			<!--  añade espacio entre filtros y la tabla -->
			<div class="row mb-5"></div>

			<!-- Tabla de usuarios -->
			<div class="table-responsive">
				<table class="table table-bordered align-middle">
					<thead class="table-light">
						<tr>
							<th>Nombre</th>
							<th>Correo Electronico</th>

							<th>Usuario</th>
							<th>Rol</th>
							<th>Fecha</th>
							<th>Editar</th>
							<th>Estado</th>
						</tr>
					</thead>
					<tbody>
						
						<%
                List<Usuario> listaUsuarios = (List<Usuario>) request.getAttribute("listaUsuarios");
                if (listaUsuarios != null && !listaUsuarios.isEmpty()) {
                    for (Usuario u : listaUsuarios) {
            %>
                <tr>
                    <td><%= u.getId_usuario() %></td>
                    <td><%= u.getNombre_usuario() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getUsuario() %></td>
                    <td><%= (u.getId_rol() == 1 ? "Administrador" : "Vendedor") %></td>
                    <td>
                        <span class="badge <%= (u.getEstado() == 1 ? "bg-success" : "bg-secondary") %>">
                            <%= (u.getEstado() == 1 ? "Activo" : "Inactivo") %>
                        </span>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6" class="text-center text-muted">No hay usuarios registrados.</td>
                </tr>
            <%
                }
            %>

					</tbody>
				</table>
			</div>



			<!--  -->
		</div>


		<!-- Modal Nuevo Usuario -->
		<div class="modal fade" id="nuevoUsuarioModal" tabindex="-1"
			aria-hidden="true">
			<div class="modal-dialog modal-lg">
				<div class="modal-content shadow-lg">
					<div class="modal-header bg text-dark">
						<h5 class="modal-title">
							<i class="bi bi-person-plus"></i> Nuevo Usuario
						</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal" aria-label="Cerrar"></button>
					</div>

					<!-- Formulario para registrar usuario -->
					<form action="UsuarioServlet?action=insertar" method="post">
						<div class="modal-body">
							<div class="row g-3">

								<!-- Nombre -->
								<div class="col-md-6">
									<label class="form-label">Nombre completo</label> <input
										type="text" class="form-control" name="nombre"
										id="nombreUsuario" required>
								</div>

								<!-- Correo -->
								<div class="col-md-6">
									<label class="form-label">Correo electrónico</label> <input
										type="email" class="form-control" name="correo"
										id="correoUsuario" required>
								</div>

								<!-- Usuario -->
								<div class="col-md-6">
									<label class="form-label">Usuario</label> <input type="text"
										class="form-control" name="usuario" id="usuarioUsuario"
										required>
								</div>

								<!-- Contraseña -->
								<div class="col-md-6">
									<label class="form-label">Contraseña</label> <input
										type="password" class="form-control" name="contrasena"
										id="contrasenaUsuario" required>
								</div>

								<!-- Rol -->
								<div class="col-md-6">
									<label class="form-label">Rol</label> <select
										class="form-select" name="rol" id="rolUsuario" required>
										<option value="" disabled selected>Seleccione un rol</option>
										<option value="1">Administrador</option>
										<option value="2">Vendedor</option>
									</select>
								</div>

								<!-- Estado -->
								<div class="col-md-6">
									<label class="form-label">Estado</label> <select
										class="form-select" name="estado" id="estadoUsuario" required>
										<option value="1">Activo</option>
										<option value="0">Inactivo</option>
									</select>
								</div>

							</div>
						</div>

						<div class="modal-footer">
							<button type="button" class="btn btn-secondary"
								data-bs-dismiss="modal">Cancelar</button>
							<button type="submit" class="btn btn-primary">Guardar
								Usuario</button>
						</div>
					</form>
				</div>
			</div>
		</div>

		<!-- Modal Editar Usuario -->
		<div class="modal fade" id="editarUsuarioModal" tabindex="-1"
			aria-hidden="true">
			<div class="modal-dialog modal-lg">
				<div class="modal-content shadow-lg">
					<div class="modal-header bg text-dark">
						<h5 class="modal-title">
							<i class="bi bi-pencil-square"></i> Editar Usuario
						</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal"
							aria-label="Cerrar"></button>
					</div>
					<form id="formEditarUsuario">
						<div class="modal-body">
							<input type="hidden" id="idUsuarioEditar">
							<div class="row g-3">
								<!-- Nombre -->
								<div class="col-md-6">
									<label class="form-label">Nombre completo</label> <input
										type="text" class="form-control" id="nombreUsuarioEditar"
										required>
								</div>
								<!-- Correo -->
								<div class="col-md-6">
									<label class="form-label">Correo electrónico</label> <input
										type="email" class="form-control" id="correoUsuarioEditar"
										required>
								</div>
								<!-- Usuario -->
								<div class="col-md-6">
									<label class="form-label">Usuario</label> <input type="text"
										class="form-control" id="usuarioUsuarioEditar" required>
								</div>
								<!-- Contraseña (opcional para actualizar) -->
								<div class="col-md-6">
									<label class="form-label">Nueva Contraseña</label> <input
										type="password" class="form-control"
										id="passwordUsuarioEditar"> <small class="text-muted">Déjelo
										vacío si no desea cambiar la contraseña</small>
								</div>
								<!-- Rol -->
								<div class="col-md-6">
									<label class="form-label">Rol</label> <select
										class="form-select" id="rolUsuarioEditar" required>
										<option value="administrador">Administrador</option>
										<option value="vendedor">Vendedor</option>
									</select>
								</div>
								<!-- Estado -->
								<div class="col-md-6">
									<label class="form-label">Estado</label> <select
										class="form-select" id="estadoUsuarioEditar" required>
										<option value="activo">Activo</option>
										<option value="inactivo">Inactivo</option>
									</select>
								</div>
							</div>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-secondary"
								data-bs-dismiss="modal">Cancelar</button>
							<button type="submit" class="btn btn-warning">Actualizar
								Usuario</button>
						</div>
					</form>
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