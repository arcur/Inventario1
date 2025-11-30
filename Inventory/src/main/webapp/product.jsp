<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<title>Productos - Sistema de Inventario</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">

<style>
  .modal-content { border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); }
  .modal-header { background-color: #0d6efd; color: white; border-top-left-radius: 15px; border-top-right-radius: 15px; }
  .modal-footer { border-top: none; }
  #tablaProductos th, #tablaProductos td { text-align: center; padding: 10px; }
</style>
</head>

<body>

<jsp:include page="includes/menu.jsp"></jsp:include>

<div class="content">
  <div class="header-main">Gestión de Productos</div>

  <div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h4 class="mb-0">Lista de Productos</h4>
      <button class="btn btn-primary shadow-sm" data-bs-toggle="modal" data-bs-target="#modalProducto">
        <i class="bi bi-plus-circle"></i> Nuevo Producto
      </button>
    </div>

    <div class="row mb-3">
        <div class="col-md-4">
            <select id="filtroEstadoProducto" class="form-select">
                <option value="todos">Mostrar: Todos</option>
                <option value="true">Activos</option>
                <option value="false">Inactivos</option>
            </select>
        </div>
        <div class="col-md-8">
            <input type="text" id="buscarNombreProducto" class="form-control"
                placeholder="Buscar por Nombre o SKU">
        </div>
    </div>

    <div class="table-responsive rounded shadow-sm">
      <table id="tablaProductos" class="table table-striped align-middle text-center mb-0">
        <thead class="table-primary text-white bg-primary">
          <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>SKU</th>
            <th>Categoría</th>
            <th>Proveedor</th>
            <th>Estado</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody></tbody>
      </table>
    </div>
    
    <div class="d-flex justify-content-end mb-3 mt-3">
        <button class="btn btn-success me-2" id="exportProductosExcelBtn">
            <i class="bi bi-file-earmark-excel"></i> Exportar a Excel
        </button>
        <button class="btn btn-danger" id="exportProductosPdfBtn">
            <i class="bi bi-file-earmark-pdf"></i> Exportar a PDF
        </button>
    </div>
  </div>

  <footer class="mt-4">
    <jsp:include page="includes/footer.jsp"></jsp:include>
  </footer>
</div>

<div class="modal fade" id="modalProducto" tabindex="-1" aria-labelledby="modalProductoLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 shadow-lg rounded-4">

      <div class="modal-header rounded-top-4">
        <h5 class="modal-title fw-semibold" id="modalProductoLabel">
          <i class="bi bi-plus-circle"></i> Agregar Producto
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
      </div>

      <div class="modal-body px-4 py-3">
        <form id="formProducto">
          <input type="hidden" id="productoId">
          <div class="mb-3">
            <label for="nombreProducto" class="form-label fw-medium">Nombre</label>
            <input type="text" class="form-control" id="nombreProducto" required>
          </div>
          <div class="mb-3">
            <label for="skuProducto" class="form-label fw-medium">SKU</label>
            <input type="text" class="form-control" id="skuProducto" required>
          </div>
          <div class="mb-3">
            <label for="categoriaProducto" class="form-label fw-medium">Categoría</label>
            <input type="text" id="categoriaProducto" class="form-control" required placeholder="Ej: Teclado">
          </div>
          <div class="mb-3">
            <label for="proveedorProducto" class="form-label fw-medium">Proveedor</label>
            <input type="text" id="proveedorProducto" class="form-control" placeholder="Ej: Proveedor 1">
          </div>
          <div class="mb-3">
            <label for="descripcionProducto" class="form-label fw-medium">Descripción</label>
            <textarea id="descripcionProducto" class="form-control" rows="2"></textarea>
          </div>
          <div class="mb-3">
            <label for="estadoProducto" class="form-label fw-medium">Estado</label>
            <select id="estadoProducto" class="form-select">
              <option value="true">Activo</option>
              <option value="false">Inactivo</option>
            </select>
          </div>
        </form>
      </div>

      <div class="modal-footer border-0 px-4 pb-4">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
          <i class="bi bi-x-circle"></i> Cancelar
        </button>
        <button type="submit" form="formProducto" class="btn btn-primary fw-semibold px-4 shadow-sm">
          <i class="bi bi-save2"></i> Guardar
        </button>
      </div>

    </div>
  </div>
</div>


<div class="modal fade" id="modalEditarProducto" tabindex="-1" aria-labelledby="modalEditarProductoLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header rounded-top-4">
                <h5 class="modal-title fw-semibold" id="modalEditarProductoLabel">
                    <i class="bi bi-pencil-square"></i> Editar Producto
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>

            <div class="modal-body px-4 py-3">
                <form id="formEditarProducto"> 
                    <input type="hidden" id="editarProductoId"> 
                    
                    <div class="mb-3">
                        <label for="editarNombreProducto" class="form-label fw-medium">Nombre</label>
                        <input type="text" class="form-control" id="editarNombreProducto" required>
                    </div>
                    <div class="mb-3">
                        <label for="editarSkuProducto" class="form-label fw-medium">SKU</label>
                        <input type="text" class="form-control" id="editarSkuProducto" required>
                    </div>
                    <div class="mb-3">
                        <label for="editarCategoriaProducto" class="form-label fw-medium">Categoría</label>
                        <input type="text" id="editarCategoriaProducto" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label for="editarProveedorProducto" class="form-label fw-medium">Proveedor</label>
                        <input type="text" id="editarProveedorProducto" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label for="editarDescripcionProducto" class="form-label fw-medium">Descripción</label>
                        <textarea id="editarDescripcionProducto" class="form-control" rows="2"></textarea>
                    </div>
                    <div class="mb-3">
                        <label for="editarEstadoProducto" class="form-label fw-medium">Estado</label>
                        <select id="editarEstadoProducto" class="form-select">
                            <option value="true">Activo</option>
                            <option value="false">Inactivo</option>
                        </select>
                    </div>
                </form>
            </div>

            <div class="modal-footer border-0 px-4 pb-4">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle"></i> Cancelar
                </button>
                <button type="submit" form="formEditarProducto" class="btn btn-primary fw-semibold px-4 shadow-sm">
                    <i class="bi bi-save2"></i> Actualizar
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/funciones.js"></script>
</body>
</html>