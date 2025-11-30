<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reportes - ElectroMax</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">
<style>
/* Estilo para mejorar las tarjetas de métricas */
.metric-card {
    /* Agrega un borde sutil para destacarlas */
    border-left: 4px solid var(--bs-primary); 
    transition: transform 0.2s, box-shadow 0.2s;
}
.metric-card:hover {
    transform: translateY(-2px); /* Pequeño levantamiento */
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}
</style>
</head>
<body>
	<jsp:include page="includes/menu.jsp"></jsp:include>
	
	<div class="content">
		<div class="header-main">Centro de Reportes Analíticos</div>

		<div class="container mt-4">
			
			<div class="card shadow-lg mb-4 p-4">
				<h5 class="card-title text-primary mb-3"><i class="bi bi-calendar-range"></i> Selección de Período</h5>
				<form id="formFiltros" class="row g-3 align-items-end">
					<div class="col-md-4">
						<label for="fechaInicio" class="form-label">Fecha de Inicio</label>
						<input type="date" class="form-control" id="fechaInicio" value="2025-08-01">
					</div>
					<div class="col-md-4">
						<label for="fechaFin" class="form-label">Fecha Fin</label>
						<input type="date" class="form-control" id="fechaFin" value="2025-08-30">
					</div>
					<div class="col-md-4">
						<button type="submit" class="btn btn-primary w-100">
							<i class="bi bi-search"></i> Aplicar Filtro
						</button>
					</div>
				</form>
			</div>
            
            <div class="row text-center g-4 mb-4">
				<div class="col-md-3">
					<div class="card p-3 shadow-sm metric-card border-primary">
						<div class="card-body">
							<h5 class="card-title text-primary"><i class="bi bi-cash-stack"></i> Ventas Totales</h5>
							<h2 class="card-text fw-bold">$5,450.00</h2>
							<p class="text-muted"><small>Últimos 30 días</small></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="card p-3 shadow-sm metric-card border-success">
						<div class="card-body">
							<h5 class="card-title text-success"><i class="bi bi-box-seam"></i> Productos Vendidos</h5>
							<h2 class="card-text fw-bold">128</h2>
							<p class="text-muted"><small>Últimos 30 días</small></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="card p-3 shadow-sm metric-card border-info">
						<div class="card-body">
							<h5 class="card-title text-info"><i class="bi bi-boxes"></i> Stock Disponible</h5>
							<h2 class="card-text fw-bold">750</h2>
							<p class="text-muted"><small>Total de artículos</small></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="card p-3 shadow-sm metric-card border-warning">
						<div class="card-body">
							<h5 class="card-title text-warning"><i class="bi bi-person-fill"></i> Top Vendedor</h5>
							<h2 class="card-text fw-bold">Ana Gómez</h2>
							<p class="text-muted"><small>$2,100 en ventas</small></p>
						</div>
					</div>
				</div>
			</div>

			<div class="row g-4 mb-4">
				<div class="col-md-6">
					<div class="card p-3 shadow-sm">
						<div class="card-body">
							<h5 class="card-title text-center text-primary">Ventas Mensuales</h5>
							<canvas id="graficoVentas" width="400" height="200"></canvas>
						</div>
					</div>
				</div>
				<div class="col-md-6">
					<div class="card p-3 shadow-sm">
						<div class="card-body">
							<h5 class="card-title text-center text-primary">Productos más vendidos</h5>
							<canvas id="graficoProductos" width="400" height="200"></canvas>
						</div>
					</div>
				</div>
			</div>

			
			
			
			<div class="card shadow-lg mb-4">
    <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
        <h5 class="mb-0"><i class="bi bi-table"></i> Reporte Detallado de Movimientos</h5>
        <div>
            <button class="btn btn-sm btn-light text-success me-2" id="exportExcelBtn">
                <i class="bi bi-file-earmark-excel"></i> Exportar Excel
            </button>
            <button class="btn btn-sm btn-light text-danger" id="exportPdfBtn">
                <i class="bi bi-file-earmark-pdf"></i> Exportar PDF
            </button>
        </div>
    </div>
    
    <div class="card-body">
        <ul class="nav nav-tabs mb-3" id="reporteTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active fw-bold" id="ventas-tab" data-bs-toggle="tab" data-bs-target="#ventas" type="button" role="tab" aria-selected="true">
                    <i class="bi bi-cart-check"></i> Ventas
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link fw-bold text-success" id="entradas-tab" data-bs-toggle="tab" data-bs-target="#entradas" type="button" role="tab" aria-selected="false">
                    <i class="bi bi-box-arrow-in-down"></i> Entradas
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link fw-bold text-danger" id="salidas-tab" data-bs-toggle="tab" data-bs-target="#salidas" type="button" role="tab" aria-selected="false">
                    <i class="bi bi-box-arrow-up"></i> Salidas
                </button>
            </li>
        </ul>

        <div class="tab-content" id="reporteTabsContent">
            
            <div class="tab-pane fade show active" id="ventas" role="tabpanel" aria-labelledby="ventas-tab">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle" id="reporteTabla">
                        <thead class="table-primary text-white">
                            <tr>
                                <th>ID Venta</th>
                                <th>Producto</th>
                                <th>Cantidad</th>
                                <th>Total</th>
                                <th>Cliente</th>
                                <th>Fecha</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>F-001</td>
                                <td>Laptop Gamer</td>
                                <td>1</td>
                                <td>$1,200.00</td>
                                <td>Carlos Pérez</td>
                                <td>17-08-2025</td>
                            </tr>
                            <tr>
                                <td>F-002</td>
                                <td>Teclado Mecánico</td>
                                <td>2</td>
                                <td>$300.00</td>
                                <td>Ana López</td>
                                <td>17-08-2025</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="tab-pane fade" id="entradas" role="tabpanel" aria-labelledby="entradas-tab">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle" id="tablaEntradas">
                        <thead class="table-success text-white"> <tr>
                                <th>ID Entrada</th>
                                <th>Producto</th>
                                <th>Cantidad</th>
                                <th>Costo Unit.</th>
                                <th>Proveedor</th>
                                <th>Fecha</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>E-104</td>
                                <td>Mouse Logitech</td>
                                <td>50</td>
                                <td>$15.00</td>
                                <td>TechDist S.A.</td>
                                <td>15-08-2025</td>
                            </tr>
                            <tr>
                                <td>E-105</td>
                                <td>Monitor LG 24"</td>
                                <td>20</td>
                                <td>$120.00</td>
                                <td>Importadora Global</td>
                                <td>16-08-2025</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="tab-pane fade" id="salidas" role="tabpanel" aria-labelledby="salidas-tab">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle" id="tablaSalidas">
                        <thead class="table-danger text-white"> <tr>
                                <th>ID Salida</th>
                                <th>Producto</th>
                                <th>Cantidad</th>
                                <th>Motivo</th>
                                <th>Autorizado por</th>
                                <th>Fecha</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>S-009</td>
                                <td>Teclado Básico</td>
                                <td>1</td>
                                <td>Uso Interno (Recepción)</td>
                                <td>Admin</td>
                                <td>10-08-2025</td>
                            </tr>
                            <tr>
                                <td>S-010</td>
                                <td>Mouse Genérico</td>
                                <td>2</td>
                                <td>Merma (Dañado)</td>
                                <td>Supervisor</td>
                                <td>12-08-2025</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>
			
			
			
			
			
			
			

		<footer class="mt-4">
			<jsp:include page="includes/footer.jsp"></jsp:include>
		</footer>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>

	<script>
	// --- Funcionalidad de Gráficos (Chart.js) ---
    document.addEventListener("DOMContentLoaded", function () {
        
        // 1. Configuración de Gráficos (Se mantiene igual)
        const ctxVentas = document.getElementById('graficoVentas')?.getContext('2d');
        if (ctxVentas) {
            new Chart(ctxVentas, {
                type: 'line',
                data: {
                    labels: ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun'],
                    datasets: [{
                        label: 'Ventas ($)',
                        data: [1500, 2200, 1800, 2900, 2500, 3100],
                        borderColor: 'rgb(75, 192, 192)',
                        tension: 0.3,
                        fill: true, 
                        backgroundColor: 'rgba(75, 192, 192, 0.2)'
                    }]
                },
                options: {
                    plugins: { legend: { display: false } }, 
                    scales: { y: { beginAtZero: true } }
                }
            });
        }

        const ctxProductos = document.getElementById('graficoProductos')?.getContext('2d');
        if (ctxProductos) {
            new Chart(ctxProductos, {
                type: 'bar',
                data: {
                    labels: ['Laptop', 'Teclado', 'Mouse', 'Monitor'],
                    datasets: [{
                        label: 'Unidades Vendidas',
                        data: [50, 75, 120, 45],
                        backgroundColor: [
                            'rgba(255, 99, 132, 0.7)',
                            'rgba(54, 162, 235, 0.7)',
                            'rgba(255, 206, 86, 0.7)',
                            'rgba(75, 192, 192, 0.7)'
                        ],
                        borderColor: 'rgba(0, 0, 0, 0.1)', 
                        borderWidth: 1
                    }]
                },
                options: {
                    plugins: { legend: { display: false } }, 
                    scales: { y: { beginAtZero: true } }
                }
            });
        }
        
        // ==============================================================
        // === NUEVA LÓGICA DE EXPORTACIÓN (REEMPLAZA LO ANTERIOR) ===
        // ==============================================================
        
        // Función auxiliar para saber qué pestaña está visible
        function getActiveTable() {
            // Busca la tabla dentro del panel activo (.tab-pane.active)
            const activeTable = document.querySelector('.tab-pane.active table');
            // Busca el botón de la pestaña activa para saber el nombre
            const activeTabButton = document.querySelector('.nav-link.active');
            
            if (!activeTable || !activeTabButton) return null;

            let filename = "Reporte";
            const tabId = activeTabButton.id;

            // Define el nombre del archivo según la pestaña
            if(tabId === 'ventas-tab') filename = "Reporte_Ventas_ElectroMax";
            else if(tabId === 'entradas-tab') filename = "Reporte_Entradas_ElectroMax";
            else if(tabId === 'salidas-tab') filename = "Reporte_Salidas_ElectroMax";
            
            return { table: activeTable, filename: filename };
        }

        // 1. Exportar a Excel Dinámico
        document.getElementById('exportExcelBtn')?.addEventListener('click', function() {
            const data = getActiveTable();
            if (!data) {
                alert("No hay una tabla activa para exportar.");
                return;
            }
            
            const wb = XLSX.utils.table_to_book(data.table, { sheet: "Reporte" });
            XLSX.writeFile(wb, data.filename + '.xlsx'); 
        });
        
        // 2. Exportar a PDF Dinámico
        document.getElementById('exportPdfBtn')?.addEventListener('click', function() {
            const { jsPDF } = window.jspdf;
            const doc = new jsPDF('p', 'pt', 'letter');
            
            const data = getActiveTable();
            if (!data) {
                alert("No hay una tabla activa para exportar.");
                return;
            }

            // Colores personalizados según el tipo de reporte
            let headerColor = [3, 117, 240]; // Azul (Por defecto/Ventas)
            if (data.filename.includes("Entradas")) headerColor = [25, 135, 84]; // Verde
            if (data.filename.includes("Salidas")) headerColor = [220, 53, 69]; // Rojo
            
            doc.autoTable({ 
                html: data.table,
                startY: 60,
                headStyles: { fillColor: headerColor },
                didDrawPage: function (dataOpts) {
                    // Título del PDF
                    doc.setFontSize(18);
                    // Limpia el nombre del archivo para usarlo como título (quita guiones bajos)
                    const title = data.filename.replace(/_/g, " ").replace("ElectroMax", ""); 
                    doc.text(title, 40, 30);
                    
                    doc.setFontSize(10);
                    doc.text("Generado el: " + new Date().toLocaleDateString(), 40, 45);
                }
            });
            
            doc.save(data.filename + '.pdf');
        });
        
        // ==============================================================
        // ==============================================================

        // --- Lógica del Filtro (Se mantiene igual) ---
        document.getElementById('formFiltros')?.addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Filtro aplicado (Simulación).');
        });
    });
	</script>
</body>
</html>