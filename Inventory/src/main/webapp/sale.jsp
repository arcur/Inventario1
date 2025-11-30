<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<title>Registrar Venta - ElectroMax</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">
<style>
/* Estilo corporativo azul oscuro */
.header-main {
	background-color: #0d3b66;
	color: white;
	font-size: 1.5rem;
	font-weight: bold;
	padding: 15px;
	border-radius: 10px;
	text-align: center;
	margin-bottom: 20px;
}

.btn-finalizar {
	background-color: #0d3b66;
	color: #fff;
	border: none;
	border-radius: 8px;
	padding: 10px 20px;
	font-weight: bold;
	transition: 0.3s;
}

.btn-finalizar:hover {
	background-color: #0b2f52;
	color: #f1f1f1;
}

.boleta-header {
	background-color: #0d3b66;
	color: white;
}
</style>
</head>

<body>
	<!-- Incluir menú lateral -->
	<jsp:include page="includes/menu.jsp"></jsp:include>

	<!-- Contenido principal -->
	<div class="content">
		<div class="header-main">Registrar Venta</div>

		<div class="container mt-4">


			<!-- Selección de producto -->
			<div class="card shadow-sm p-4 mb-4">
				<h5 class="mb-4" style="color: #003366;">Agregar Producto</h5>
				<div class="row g-3 align-items-end">
				
				<!-- Campo para código/SKU -->
  <div class="col-md-2">
    <label for="codigoProducto" class="form-label">Código/SKU</label>
    <input type="text" id="codigoProducto" class="form-control" placeholder="Ej: A12345">
  </div>
				
					<div class="col-md-3">
						<label class="form-label">Producto</label> <select
							class="form-select" id="producto">
							<option selected disabled>Seleccione un producto</option>
							<option value="Laptop Dell">Laptop Dell</option>
							<option value="Mouse Logitech">Mouse Logitech</option>
							<option value="Impresora HP">Impresora HP</option>
						</select>
					</div>
					<div class="col-md-2">
						<label class="form-label">Precio (S/)</label> <input type="number"
							id="precio" class="form-control" readonly>
					</div>
					<div class="col-md-2">
						<label class="form-label">Cantidad</label> <input type="number"
							id="cantidad" class="form-control" min="1" value="1">
					</div>
					<div class="col-md-3 text-end">
						<button class="btn btn-success w-100" onclick="agregarProducto()">
							<i class="bi bi-cart-plus"></i> Agregar
						</button>
					</div>
				</div>
			</div>

			<!-- Tabla de productos agregados -->
			<div class="card shadow-sm p-4">
				<h5 class="mb-4" style="color: #003366;">Agregar Producto</h5>
				<div class="table-responsive">
					<table class="table table-bordered text-center align-middle">
						<thead class="table-dark">
							<tr>
								<th>Producto</th>
								<th>Precio (S/)</th>
								<th>Cantidad</th>
								<th>Subtotal (S/)</th>
								<th>Acciones</th>
							</tr>
						</thead>
						<tbody id="tablaVenta">
							<!-- Aquí se agregan los productos con JS -->
						</tbody>
					</table>
				</div>
			</div>

			<!-- Resumen y datos básicos -->
			<div class="mt-4">
			<div class="row">
				<div class="col-md-6">
					<div class="card shadow-sm p-4 mb-4">
						<h6 class="card-title">Datos básicos</h6>
						<div class="mb-4">
							<label class="form-label">Vendedor</label> <input id="vendedor"
								class="form-control" placeholder="Nombre del vendedor"
								value="Admin">
						</div>
						<div class="mb-3">
							<label class="form-label">Método de Pago</label> <select
								id="metodoPago" class="form-select">
								<option>Efectivo</option>
								<option>Tarjeta</option>
								<option>Yape/Plin</option>
								<option>Transferencia</option>
							</select>
						</div>
					</div>
				</div>

				<div class="col-md-6">
					<div class="card shadow-sm p-3 mb-4">
						<h6 class="card-title">Resumen</h6>
						<ul class="list-group">
							<li
								class="list-group-item d-flex justify-content-between align-items-center">
								Subtotal: <span id="subtotalMain">S/ 0.00</span>
							</li>
							<li
								class="list-group-item d-flex justify-content-between align-items-center">
								IGV (18%): <span id="igvMain">S/ 0.00</span>
							</li>
							<li
								class="list-group-item d-flex justify-content-between align-items-center bg-light">
								<strong>Total:</strong> <strong id="totalMain">S/ 0.00</strong>
							</li>
						</ul>
					</div>
				</div>
			</div>
			</div>

			<!-- Botón finalizar -->
			<div class="text-end mt-3">
				<button class="btn btn-finalizar" data-bs-toggle="modal"
					data-bs-target="#modalBoleta" onclick="generarBoleta()">
					<i class="bi bi-receipt"></i> Finalizar Venta
				</button>
			</div>

			<!-- Modal Boleta/Factura -->
			<div class="modal fade" id="modalBoleta" tabindex="-1"
				aria-hidden="true">
				<div class="modal-dialog modal-lg modal-dialog-centered">
					<div class="modal-content">
						<!-- Encabezado -->
						<div class="modal-header boleta-header">
							<h5 class="modal-title">
								<i class="bi bi-receipt"></i> Boleta de Venta
							</h5>
							<button type="button" class="btn-close btn-close-white"
								data-bs-dismiss="modal"></button>
						</div>

						<div class="modal-body">
							<!-- Datos Empresa -->
							<div class="text-center mb-3">
								<h3 class="fw-bold">ElectroMax</h3>
								<p class="mb-0">RUC: 20567891234</p>
								<p class="mb-0">Av. Principal 123 - Lima</p>
								<p class="mb-0">Tel: (01) 456789 - info@electromax.com</p>
							</div>
							<hr>

							<!-- Tipo de comprobante -->
							<div class="mb-3">
								<label class="form-label">Tipo de Comprobante:</label> <select
									class="form-select" id="tipoComprobante">
									<option value="boleta">Boleta</option>
									<option value="factura">Factura</option>
								</select>
							</div>

							<!-- Datos Cliente -->
							<div id="datosCliente">
								<div class="mb-2">
									<label class="form-label">Nombre / Razón Social:</label> <input
										type="text" class="form-control" id="nombreCliente"
										placeholder="Ej: Juan Pérez">
								</div>
								<div class="mb-2">
									<label class="form-label" id="labelDoc">DNI:</label> <input
										type="text" class="form-control" id="docCliente"
										placeholder="Ej: 12345678">
								</div>
							</div>

							<!-- Fecha y hora -->
							<div class="mb-3">
								<label class="form-label">Fecha y Hora:</label> <input
									type="text" class="form-control" id="fechaHora" readonly>
							</div>

							<!-- Detalle de productos -->
							<table class="table table-bordered text-center">
								<thead class="table-light">
									<tr>
										<th>Cantidad</th>
										<th>Código</th>
										<th>Descripción</th>
										<th>Precio Unitario</th>
										<th>Total</th>
									</tr>
								</thead>
								<tbody id="detalleProductos"></tbody>
							</table>

							<!-- Totales -->
							<div class="text-end">
								<p>
									<strong>Subtotal:</strong> S/ <span id="subtotal">0.00</span>
								</p>
								<p>
									<strong>IGV (18%):</strong> S/ <span id="igv">0.00</span>
								</p>
								<h5>
									<strong>Total:</strong> S/ <span id="total">0.00</span>
								</h5>
							</div>
							<hr>

							<!-- Info extra -->
							<div class="row">
								<div class="col-md-6 mb-2">
									<label class="form-label">Método de Pago:</label> <select
										class="form-select">
										<option>Efectivo</option>
										<option>Tarjeta</option>
										<option>Yape/Plin</option>
									</select>
								</div>
								<div class="col-md-6 mb-2">
									<label class="form-label">Vendedor:</label> <input type="text"
										class="form-control" value="Pedro Gómez">
								</div>
							</div>
						</div>

						<!-- Footer -->
						<div class="modal-footer">
							<button class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
							<button class="btn btn-success" onclick="window.print()">Imprimir
								/ Exportar PDF</button>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
    // Simulación de precios
    const precios = { "Laptop Dell": 2500, "Mouse Logitech": 150, "Impresora HP": 1200 };
    let total = 0;
    let carrito = [];

    document.getElementById("producto").addEventListener("change", function () {
        document.getElementById("precio").value = precios[this.value] || 0;
    });

    function agregarProducto() {
        const producto = document.getElementById("producto").value;
        const precio = parseFloat(document.getElementById("precio").value);
        const cantidad = parseInt(document.getElementById("cantidad").value);

        if (!producto || !precio || cantidad <= 0) {
            alert("Seleccione un producto válido.");
            return;
        }

        const subtotal = precio * cantidad;
        carrito.push({ producto, precio, cantidad, subtotal });
        total += subtotal;

        document.getElementById("tablaVenta").insertAdjacentHTML("beforeend", `
            <tr>
                <td>${producto}</td>
                <td>S/ ${precio.toFixed(2)}</td>
                <td>${cantidad}</td>
                <td>S/ ${subtotal.toFixed(2)}</td>
                <td><button class="btn btn-danger btn-sm" onclick="eliminarProducto(this, ${subtotal})">
                    <i class="bi bi-trash"></i></button></td>
            </tr>
        `);
        document.getElementById("totalVenta").textContent = "S/ " + total.toFixed(2);
    }

    function eliminarProducto(boton, subtotal) {
        boton.closest("tr").remove();
        total -= subtotal;
        document.getElementById("totalVenta").textContent = "S/ " + total.toFixed(2);
    }

    // Generar Boleta
    function generarBoleta() {
        document.getElementById("detalleProductos").innerHTML = "";
        let subtotal = 0;

        carrito.forEach(p => {
            subtotal += p.subtotal;
            document.getElementById("detalleProductos").insertAdjacentHTML("beforeend", `
                <tr>
                    <td>${p.cantidad}</td>
                    <td>P00${Math.floor(Math.random()*90+10)}</td>
                    <td>${p.producto}</td>
                    <td>${p.precio.toFixed(2)}</td>
                    <td>${p.subtotal.toFixed(2)}</td>
                </tr>
            `);
        });

        const igv = subtotal * 0.18;
        const totalFinal = subtotal + igv;

        document.getElementById("subtotal").textContent = subtotal.toFixed(2);
        document.getElementById("igv").textContent = igv.toFixed(2);
        document.getElementById("total").textContent = totalFinal.toFixed(2);

        document.getElementById("fechaHora").value = new Date().toLocaleString("es-PE");
    }

    // Cambiar DNI/RUC según tipo de comprobante
    document.getElementById("tipoComprobante").addEventListener("change", function() {
        let label = document.getElementById("labelDoc");
        if (this.value === "factura") {
            label.textContent = "RUC:";
            document.getElementById("docCliente").placeholder = "Ej: 20601234567";
        } else {
            label.textContent = "DNI:";
            document.getElementById("docCliente").placeholder = "Ej: 12345678";
        }
    });
</script>
</body>
</html>
