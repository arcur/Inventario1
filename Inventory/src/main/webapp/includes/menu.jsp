<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<div
	class="d-flex flex-column flex-shrink-0 p-3 text-white bg-dark sidebar"
	style="width: 250px; height: 100vh; position: fixed;">

	<!-- Perfil usuario -->
	<div class="text-center mb-4">
		<img src="img/user.png" alt="Usuario" class="rounded-circle mb-2"
			width="80" height="80">
		<h5 class="mb-0">Karol Ramirez Cuesta</h5>
		<small class="text-secondary">Administrador</small>
	</div>

	<!-- Opciones menú -->
	<ul class="nav nav-pills flex-column mb-auto">
		<li class="nav-item"><a href="index.jsp"
			class="nav-link text-white">Página Principal</a></li>
		<li><a href="customers.jsp" class="nav-link text-white">Clientes</a></li>
		<!-- <li><a href="productos.jsp" class="nav-link text-white">Gestión de Productos</a></li> -->
		<!-- Gestión de productos -->
		<li><a class="nav-link text-white" data-bs-toggle="collapse"
			href="#productosSubmenu" role="button" aria-expanded="false">
				Gestión de Productos </a>
			<ul class="collapse nav flex-column ms-3" id="productosSubmenu">
				<li><a href="categoria.jsp" class="nav-link text-white">Categorías</a></li>
				<li><a href="product.jsp" class="nav-link text-white">Productos</a></li>
				<li><a href="suppliers.jsp" class="nav-link text-white">Proveedores</a></li>
			</ul></li>

		<!-- <li><a href="existencias.jsp" class="nav-link text-white">Gestión de Existencias</a></li> -->

		<!-- Gestión de existencias -->
		<li><a class="nav-link text-white" data-bs-toggle="collapse"
			href="#existenciasSubmenu" role="button" aria-expanded="false">
				Gestión de Existencias </a>
			<ul class="collapse nav flex-column ms-3" id="existenciasSubmenu">
				<li><a href="productEntry.jsp" class="nav-link text-white">Entradas</a></li>
				<li><a href="productOut.jsp" class="nav-link text-white">Salidas</a></li>
				
			</ul></li>

		<li><a href="sale.jsp" class="nav-link text-white">Facturación</a></li>
		<!-- <li><a href="usuarios.jsp" class="nav-link text-white">Gestión de Usuarios</a></li> -->

		<!-- Gestión de usuarios -->
		<li><a class="nav-link text-white" data-bs-toggle="collapse"
			href="#usuariosSubmenu" role="button" aria-expanded="false">
				Gestión de Usuarios </a>
			<ul class="collapse nav flex-column ms-3" id="usuariosSubmenu">
				<li><a href="roles.jsp" class="nav-link text-white">Roles</a></li>
				<li><a href="users.jsp" class="nav-link text-white">Usuarios</a></li>
			</ul></li>

		<li><a href="reportes.jsp" class="nav-link text-white">Reportes</a></li>
		<!-- <li><a href="configuracion.jsp" class="nav-link text-white">Configuración</a></li> -->

		<!-- Configuración -->
		<li><a class="nav-link text-white" data-bs-toggle="collapse"
			href="#configSubmenu" role="button" aria-expanded="false">
				Configuración </a>
			<ul class="collapse nav flex-column ms-3" id="configSubmenu">
				<li><a href="empresa.jsp" class="nav-link text-white">Información
						de la empresa</a></li>
			</ul></li>
	</ul>
	
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<!-- Cerrar sesión al final -->
	<div class="mt-auto">
		<a class="nav-link text-danger" href="login.jsp">Cerrar Sesión</a>
	</div>


</div>



