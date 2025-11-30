<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Proveedores - Sistema de Inventario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link href="css/menu.css" rel="stylesheet">
</head>
<body>
    <!-- Menú lateral -->
    <jsp:include page="includes/menu.jsp"></jsp:include>

    <!-- Contenido principal -->
    <div class="content">
        <div class="header-main">Gestión de Proveedores</div>

        <div class="container mt-4">
            <!-- Encabezado -->
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="mb-0">Lista de Proveedores</h4>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalProveedor">
                    <i class="bi bi-plus-circle"></i> Proveedor Nuevo
                </button>
            </div>

            <!-- Filtro y Buscador -->
            <div class="row mb-3">
                <div class="col-md-3">
                    <input type="text" id="buscarNombre" class="form-control" placeholder="Buscar por nombre">
                </div>
                <div class="col-md-3">
                    <input type="text" id="buscarTelefono" class="form-control" placeholder="Buscar por teléfono">
                </div>
                <div class="col-md-3">
                    <select id="filtroEstado" class="form-select">
                        <option value="todos">Mostrar: Todos</option>
                        <option value="activo">Activos</option>
                        <option value="inactivo">Inactivos</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <button class="btn btn-outline-secondary w-100">
                        <i class="bi bi-search"></i> Buscar
                    </button>
                </div>
            </div>

            <!-- Tabla -->
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle" id="tablaProveedores">
                    <thead class="table-light">
                        <tr>
                            <th>Nombre</th>
                            <th>Correo</th>
                            <th>Teléfono</th>
                            <th>Dirección</th>
                            <th>Usuario</th>
                            <th>Fecha de registro</th>
                            <th class="text-center">Editar</th>
                            <th class="text-center">Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr data-estado="activo">
                            <td>Import teclados </td>
                            <td>contacto@importTec.com</td>
                            <td>987654321</td>
                            <td>Av. Los Pinos 123</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
                                    <i class="bi bi-pencil"></i>
                                </button>
                            </td>
                            <td class="text-center">
                                <span class="badge bg-success">Activo</span>
                                <button class="btn btn-sm btn-outline-danger ms-2">
                                    <i class="bi bi-slash-circle"></i> Inactivar
                                </button>
                            </td>
                        </tr>
                        <tr data-estado="inactivo">
                            <td>Audifonos S.A.C</td>
                            <td>Audifonos@gmail.com</td>
                            <td>912345678</td>
                            <td>Jr. Comercio 456</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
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
                        
                        <tr data-estado="inactivo">
                            <td>Audifonos S.A.C</td>
                            <td>Audifonos@gmail.com</td>
                            <td>912345678</td>
                            <td>Jr. Comercio 456</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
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
                        
                        <tr data-estado="inactivo">
                            <td>Audifonos S.A.C</td>
                            <td>Audifonos@gmail.com</td>
                            <td>912345678</td>
                            <td>Jr. Comercio 456</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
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
                        
                        <tr data-estado="inactivo">
                            <td>Audifonos S.A.C</td>
                            <td>Audifonos@gmail.com</td>
                            <td>912345678</td>
                            <td>Jr. Comercio 456</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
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
                        
                        <tr data-estado="inactivo">
                            <td>Camaras Web S.A.C</td>
                            <td>Audifonos@gmail.com</td>
                            <td>912345678</td>
                            <td>Jr. Comercio 456</td>
                            <td>Yanina</td>
                            <td>12-09-2025</td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#modalEditarProveedor">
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
                    <button class="btn btn-success me-2">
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

    <!-- Modal Nuevo Proveedor -->
    <div class="modal fade" id="modalProveedor" tabindex="-1" aria-labelledby="modalProveedorLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">

          <!-- Header -->
          <div class="modal-header">
            <h5 class="modal-title" id="modalProveedorLabel">Agregar Nuevo Proveedor</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
          </div>

          <!-- Body -->
          <div class="modal-body">
            <form id="formProveedor">
              <div class="mb-3">
                <label for="nombreProveedor" class="form-label">Nombre</label>
                <input type="text" class="form-control" id="nombreProveedor" name="nombreProveedor" required>
              </div>
              <div class="mb-3">
                <label for="correoProveedor" class="form-label">Correo</label>
                <input type="email" class="form-control" id="correoProveedor" name="correoProveedor" required>
              </div>
              <div class="mb-3">
                <label for="telefonoProveedor" class="form-label">Teléfono</label>
                <input type="text" class="form-control" id="telefonoProveedor" name="telefonoProveedor" required>
              </div>
              <div class="mb-3">
                <label for="direccionProveedor" class="form-label">Dirección</label>
                <textarea class="form-control" id="direccionProveedor" name="direccionProveedor"></textarea>
              </div>
            </form>
          </div>

          <!-- Footer -->
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
            <button type="submit" form="formProveedor" class="btn btn-primary">Guardar</button>
          </div>

        </div>
      </div>
    </div>

    <!-- Modal Editar Proveedor -->
    <div class="modal fade" id="modalEditarProveedor" tabindex="-1" aria-labelledby="modalEditarProveedorLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">

          <!-- Header -->
          <div class="modal-header">
            <h5 class="modal-title" id="modalEditarProveedorLabel">Editar Proveedor</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
          </div>

          <!-- Body -->
          <div class="modal-body">
            <form id="formEditarProveedor">
              <div class="mb-3">
                <label for="editarNombreProveedor" class="form-label">Nombre</label>
                <input type="text" class="form-control" id="editarNombreProveedor" name="editarNombreProveedor" required>
              </div>
              <div class="mb-3">
                <label for="editarCorreoProveedor" class="form-label">Correo</label>
                <input type="email" class="form-control" id="editarCorreoProveedor" name="editarCorreoProveedor" required>
              </div>
              <div class="mb-3">
                <label for="editarTelefonoProveedor" class="form-label">Teléfono</label>
                <input type="text" class="form-control" id="editarTelefonoProveedor" name="editarTelefonoProveedor" required>
              </div>
              <div class="mb-3">
                <label for="editarDireccionProveedor" class="form-label">Dirección</label>
                <textarea class="form-control" id="editarDireccionProveedor" name="editarDireccionProveedor"></textarea>
              </div>
            </form>
          </div>

          <!-- Footer -->
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
            <button type="submit" form="formEditarProveedor" class="btn btn-primary">Guardar Cambios</button>
          </div>

        </div>
      </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/funciones.js"></script>
</body>
</html>
