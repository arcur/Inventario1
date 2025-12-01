<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Clientes - ElectroMax</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
  <link href="css/menu.css" rel="stylesheet">
</head>

<body>
  <jsp:include page="includes/menu.jsp"></jsp:include>

  <div class="content">
    <div class="header-main">Gestión de Clientes</div>

    <div class="container mt-4">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Lista de Clientes</h4>
        <button class="btn btn-primary shadow-sm" data-bs-toggle="modal" data-bs-target="#modalCliente">
          <i class="bi bi-person-plus"></i> Nuevo Cliente
        </button>
      </div>

      <div class="table-responsive rounded shadow-sm">
        <table id="tablaClientes" class="table table-striped align-middle text-center mb-0">
          <thead class="table-primary text-white bg-primary">
            <tr>
              <th>ID</th>
              <th>Nombre</th>
              <th>Correo</th>
              <th>Teléfono</th>
              <th>DNI</th>
              <th>Dirección</th>
              <th>Usuario Registro</th>
              <th>Fecha Registro</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
              </tbody>
        </table>
      </div>
    </div>
  </div>

  <div class="modal fade" id="modalCliente" tabindex="-1" aria-labelledby="modalClienteLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content border-0 shadow-lg rounded-4">
        <div class="modal-header bg-primary text-white rounded-top-4">
          <h5 class="modal-title fw-semibold" id="modalClienteLabel">
            <i class="bi bi-person-plus"></i> Agregar Cliente
          </h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
        </div>
        <div class="modal-body px-4 py-3">
          <form id="formCliente">
            <div class="mb-3">
              <label for="nombreCliente" class="form-label fw-medium">Nombre</label>
              <input type="text" class="form-control" id="nombreCliente" placeholder="Ej: Juan Pérez" required>
            </div>
            <div class="mb-3">
              <label for="emailCliente" class="form-label fw-medium">Correo</label>
              <input type="email" class="form-control" id="emailCliente" placeholder="Ej: juan@gmail.com">
            </div>
            <div class="mb-3">
              <label for="telefonoCliente" class="form-label fw-medium">Teléfono</label>
              <input type="text" class="form-control" id="telefonoCliente" placeholder="Ej: 987654321">
            </div>
            <div class="mb-3">
              <label for="documentoCliente" class="form-label fw-medium">DNI</label>
              <input type="text" class="form-control" id="documentoCliente" maxlength="8" placeholder="Ej: 87654321" required>
            </div>
            <div class="mb-3">
              <label for="direccionCliente" class="form-label fw-medium">Dirección</label>
              <input type="text" class="form-control" id="direccionCliente" placeholder="Ej: Av. Perú 123">
            </div>
            <div class="mb-3">
              <label for="usuarioRegistroCliente" class="form-label fw-medium">Usuario Registro</label>
              <input type="text" class="form-control" id="usuarioRegistroCliente" placeholder="Ej: admin" required>
            </div>
          </form>
        </div>
        <div class="modal-footer border-0 px-4 pb-4">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button type="submit" form="formCliente" class="btn btn-primary fw-semibold px-4 shadow-sm">Guardar</button>
        </div>
      </div>
    </div>
  </div>

  <div class="modal fade" id="modalEditarCliente" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content border-0 shadow-lg rounded-4">
        <div class="modal-header bg-success text-white rounded-top-4">
          <h5 class="modal-title fw-semibold">
            <i class="bi bi-pencil-square"></i> Editar Cliente
          </h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
        </div>
        <div class="modal-body px-4 py-3">
          <form id="formEditarCliente">
            <input type="hidden" id="editarClienteId">
            
            <div class="mb-3">
              <label for="editarNombreCliente" class="form-label fw-medium">Nombre</label>
              <input type="text" class="form-control" id="editarNombreCliente" required>
            </div>
            <div class="mb-3">
              <label for="editarEmailCliente" class="form-label fw-medium">Correo</label>
              <input type="email" class="form-control" id="editarEmailCliente">
            </div>
            <div class="mb-3">
              <label for="editarTelefonoCliente" class="form-label fw-medium">Teléfono</label>
              <input type="text" class="form-control" id="editarTelefonoCliente">
            </div>
            <div class="mb-3">
              <label for="editarDocumentoCliente" class="form-label fw-medium">DNI</label>
              <input type="text" class="form-control" id="editarDocumentoCliente" required>
            </div>
            <div class="mb-3">
              <label for="editarDireccionCliente" class="form-label fw-medium">Dirección</label>
              <input type="text" class="form-control" id="editarDireccionCliente">
            </div>
          </form>
        </div>
        <div class="modal-footer border-0 px-4 pb-4">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button type="submit" form="formEditarCliente" class="btn btn-success fw-semibold px-4 shadow-sm">Actualizar</button>
        </div>
      </div>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/funciones.js"></script>

  <footer class="mt-4">
    <jsp:include page="includes/footer.jsp"></jsp:include>
  </footer>
</body>
</html>