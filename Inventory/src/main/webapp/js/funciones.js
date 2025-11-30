// === API BASE ===
const API_CLIENTES = "http://localhost:8080/api/clientes";
const API_PRODUCTOS = "http://localhost:8080/api/productos";
const API_CATEGORIAS = "http://localhost:8080/api/categorias";

// ========================================================
// === FUNCIONES CRUD DE CATEGORÍAS (COMPLETAS) ==========
// ========================================================

async function cargarCategorias() {
	const tbody = document.querySelector("#tablaCategorias tbody");
	if (!tbody) return;
	tbody.innerHTML = "";

	try {
		const res = await fetch(API_CATEGORIAS);
		if (!res.ok) throw new Error("Error al obtener categorías");
		const data = await res.json();

		data.forEach(c => {
			const estadoTexto = c.estado ? "Activo" : "Inactivo";
			const estadoClase = c.estado ? "bg-success" : "bg-secondary";
			const botonToggle = c.estado
				// Llamamos a la función global para que funcione desde el HTML
				? `<button class="btn btn-sm btn-outline-danger ms-2" onclick="window.toggleEstadoCategoria(${c.id}, false)"> 
                 <i class="bi bi-slash-circle"></i> Inactivar
               </button>`
				: `<button class="btn btn-sm btn-outline-success ms-2" onclick="window.toggleEstadoCategoria(${c.id}, true)">
                 <i class="bi bi-check-circle"></i> Activar
               </button>`;

			tbody.innerHTML += `
          <tr data-estado="${c.estado ? 'activo' : 'inactivo'}">
            <td>${c.nombre || "-"}</td>
            <td>${c.detalle || "-"}</td>
            <td>${c.usuarioRegistro || "-"}</td>
            <td class="text-center">${c.fechaRegistro ? c.fechaRegistro.split("T")[0] : "-"}</td>
            <td class="text-center">
              <button class="btn btn-sm btn-primary btn-editar" onclick="window.editarCategoria(${c.id})">
                <i class="bi bi-pencil"></i>
              </button>
            </td>
            <td class="text-center">
              <span class="badge ${estadoClase}">${estadoTexto}</span>
              ${botonToggle}
            </td>
          </tr>
        `;
		});
		aplicarFiltrosCategorias();
	} catch (error) {
		console.error("Error cargando categorías:", error);
	}
}

async function guardarCategoria(e) {
	e.preventDefault();

	const nombre = document.querySelector("#nombreCategoria")?.value.trim();
	const detalle = document.querySelector("#detalleCategoria")?.value.trim() || null;
	const usuarioRegistro = document.querySelector("#usuarioRegistroCategoria")?.value || "admin";

	if (!nombre) {
		alert("El Nombre de la Categoría es obligatorio.");
		return;
	}

	const categoria = { nombre, detalle, usuarioRegistro };
	const url = API_CATEGORIAS;

	try {
		const res = await fetch(url, {
			method: "POST",
			headers: { "Content-Type": "application/json" },
			body: JSON.stringify(categoria),
		});

		if (!res.ok) {
			const errorText = await res.text();
			throw new Error(`Error ${res.status}: ${errorText}`);
		}

		document.querySelector("#formCategoria")?.reset();
		const modalEl = document.getElementById("modalCategoria");
		const modal = modalEl ? bootstrap.Modal.getInstance(modalEl) : null;
		if (modal) modal.hide();

		setTimeout(cargarCategorias, 100);

	} catch (error) {
		console.error("Error guardando categoría:", error);
		alert(`Fallo al guardar: ${error.message}`);
	}
}


/**
 * Carga los datos de una categoría en el modal de edición
 * @param {number} id - ID de la categoría a editar
 */
window.editarCategoria = async function(id) {
	try {
		const res = await fetch(`${API_CATEGORIAS}/${id}`);
		if (!res.ok) throw new Error("Error al obtener categoría");
		const c = await res.json();

		// 1. Llenar el modal de edición (#modalEditarCategoria)
		document.querySelector("#formEditarCategoria").setAttribute("data-id", c.id);
		document.querySelector("#editarNombreCategoria").value = c.nombre || "";
		document.querySelector("#editarDetalleCategoria").value = c.detalle || "";

		// 2. Mostrar el modal
		const modalEl = document.getElementById("modalEditarCategoria");
		const modal = modalEl ? new bootstrap.Modal(modalEl) : null;
		if (modal) modal.show();

	} catch (error) {
		console.error("Error al cargar categoría para edición:", error);
		alert("No se pudo cargar la categoría para editar.");
	}
}


/**
 * Envía la actualización de la categoría
 * @param {Event} e - Evento de formulario
 */
async function actualizarCategoria(e) {
	e.preventDefault();
	const form = document.querySelector("#formEditarCategoria");
	const id = form.getAttribute("data-id");

	const nombre = document.querySelector("#editarNombreCategoria")?.value.trim();
	const detalle = document.querySelector("#editarDetalleCategoria")?.value.trim() || null;
	const usuarioRegistro = "admin"; // Se mantiene fijo por ahora

	if (!nombre || !id) {
		alert("Faltan datos para la actualización.");
		return;
	}

	// 1. Obtener la categoría existente para conservar campos como estado y fecha
	const categoriaExistente = await fetch(`${API_CATEGORIAS}/${id}`).then(r => r.json());

	const categoriaActualizada = {
		nombre: nombre,
		detalle: detalle,
		usuarioRegistro: usuarioRegistro,
		estado: categoriaExistente.estado // Conservar el estado actual
	};

	try {
		const res = await fetch(`${API_CATEGORIAS}/${id}`, {
			method: "PUT",
			headers: { "Content-Type": "application/json" },
			body: JSON.stringify(categoriaActualizada)
		});

		if (!res.ok) {
			const errorText = await res.text();
			throw new Error(`Error ${res.status}: ${errorText}`);
		}

		// Cerrar modal
		const modalEl = document.getElementById("modalEditarCategoria");
		const modal = modalEl ? bootstrap.Modal.getInstance(modalEl) : null;
		if (modal) modal.hide();

		setTimeout(cargarCategorias, 100);
		alert("Categoría actualizada con éxito.");

	} catch (error) {
		console.error("Error actualizando categoría:", error);
		alert(`Fallo al actualizar: ${error.message}`);
	}
}


/**
 * Cambia el estado de la categoría (Activar/Inactivar)
 * @param {number} id - ID de la categoría
 * @param {boolean} nuevoEstado - true para Activo, false para Inactivo
 */
window.toggleEstadoCategoria = async function(id, nuevoEstado) {
	const accion = nuevoEstado ? 'ACTIVAR' : 'INACTIVAR';
	if (!confirm(`¿Seguro que deseas ${accion} esta categoría?`)) return;

	try {
		// 1. Obtener la categoría existente para modificar solo el estado
		const resGet = await fetch(`${API_CATEGORIAS}/${id}`);
		if (!resGet.ok) throw new Error("Categoría no encontrada");
		const categoria = await resGet.json();

		// 2. Actualizar el estado
		categoria.estado = nuevoEstado;

		// 3. Enviar la actualización
		const resPut = await fetch(`${API_CATEGORIAS}/${id}`, {
			method: "PUT",
			headers: { "Content-Type": "application/json" },
			body: JSON.stringify(categoria),
		});

		if (!resPut.ok) {
			const errorText = await resPut.text();
			throw new Error(errorText);
		}

		cargarCategorias(); // Recargar la tabla
		alert(`Categoría ${accion.toLowerCase()} con éxito.`);

	} catch (error) {
		console.error(`Error al cambiar el estado de la categoría ${id}:`, error);
		alert(`Error al cambiar el estado: ${error.message}`);
	}
}


/**
 * Aplica los filtros de estado y búsqueda a la tabla de categorías
 */
function aplicarFiltrosCategorias() {
	const filtroEstado = document.getElementById("filtroEstado")?.value;
	const buscarNombre = document.getElementById("buscarNombre")?.value.toLowerCase().trim();
	const filas = document.querySelectorAll("#tablaCategorias tbody tr");

	if (!filas || filas.length === 0) return;

	filas.forEach(row => {
		const estadoFila = row.getAttribute("data-estado");
		const nombreFila = row.cells[0].textContent.toLowerCase();

		const coincideEstado = filtroEstado === "todos" || (filtroEstado === "activo" ? estadoFila === 'activo' : estadoFila === 'inactivo');
		const coincideNombre = !buscarNombre || nombreFila.includes(buscarNombre);

		if (coincideEstado && coincideNombre) {
			row.style.display = "";
		} else {
			row.style.display = "none";
		}
	});
}


// ========================================================
// === FUNCIONES CRUD DE PRODUCTOS (Se asume que existen) =
// ========================================================

async function cargarProductos() { /* ... implementación ... */ }
async function guardarProducto(e) { /* ... implementación ... */ }
// Puedes incluir todas las funciones de Producto aquí si no lo has hecho.
// Por ahora, las dejamos como placeholders para mantener el enfoque en Categorías.

// ===============================================
// === INICIALIZACIÓN (Vinculación de eventos) ===
// ===============================================

document.addEventListener("DOMContentLoaded", () => {

	// === 1. Lógica de CATEGORÍAS ===
	const tablaCategorias = document.querySelector("#tablaCategorias");
	if (tablaCategorias) {
		// Vinculación para CREAR/GUARDAR (Modal Nueva Categoría)
		const formCategoria = document.querySelector("#formCategoria");
		if (formCategoria) formCategoria.addEventListener("submit", guardarCategoria);

		// Vinculación para ACTUALIZAR (Modal Editar Categoría)
		const formEditarCategoria = document.querySelector("#formEditarCategoria");
		if (formEditarCategoria) formEditarCategoria.addEventListener("submit", actualizarCategoria); // FUNCIÓN AÑADIDA

		// Vinculación de Filtros
		const filtroEstado = document.getElementById("filtroEstado");
		const buscarNombreCat = document.getElementById("buscarNombre");

		if (filtroEstado) filtroEstado.addEventListener("change", aplicarFiltrosCategorias);
		if (buscarNombreCat) buscarNombreCat.addEventListener("input", aplicarFiltrosCategorias);

		cargarCategorias(); // Carga inicial
	}

	// === 2. Lógica de PRODUCTOS ===
	const tablaProductos = document.querySelector("#tablaProductos");
	if (tablaProductos) {
		const formProducto = document.querySelector("#formProducto");
		// const formEditarProducto = document.querySelector("#formEditarProducto"); // Si existe

		if (formProducto) formProducto.addEventListener("submit", guardarProducto);
		// if (formEditarProducto) formEditarProducto.addEventListener("submit", actualizarProducto); // Si existe

		// Cargar productos si la función existe
		// cargarProductos(); 
	}

	// === 3. Lógica de Clientes (Si existe) ===
	// ... (Mantener la lógica de Clientes si aplica) ...
});