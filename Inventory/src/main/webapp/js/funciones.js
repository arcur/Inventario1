// ========================================================
// === 1. CONFIGURACIÓN Y CONSTANTES API =================
// ========================================================
const API_CLIENTES    = "http://localhost:8080/api/clientes";
const API_PRODUCTOS   = "http://localhost:8080/api/productos";
const API_CATEGORIAS  = "http://localhost:8080/api/categorias";
const API_PROVEEDORES = "http://localhost:8080/api/proveedores"; // Requiere Backend nuevo

// ========================================================
// === 2. LÓGICA DE CATEGORÍAS ===========================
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
            
            const btnToggle = c.estado
                ? `<button class="btn btn-sm btn-outline-danger ms-2" onclick="toggleEstadoCategoria(${c.id}, false)"><i class="bi bi-slash-circle"></i> Inactivar</button>`
                : `<button class="btn btn-sm btn-outline-success ms-2" onclick="toggleEstadoCategoria(${c.id}, true)"><i class="bi bi-check-circle"></i> Activar</button>`;

            tbody.innerHTML += `
              <tr data-estado="${c.estado ? 'activo' : 'inactivo'}">
                <td>${c.nombre || "-"}</td>
                <td>${c.detalle || "-"}</td>
                <td>${c.usuarioRegistro || "-"}</td>
                <td class="text-center">${c.fechaRegistro ? c.fechaRegistro.split("T")[0] : "-"}</td>
                <td class="text-center">
                  <button class="btn btn-sm btn-primary" onclick="editarCategoria(${c.id})"><i class="bi bi-pencil"></i></button>
                </td>
                <td class="text-center">
                  <span class="badge ${estadoClase}">${estadoTexto}</span>
                  ${btnToggle}
                </td>
              </tr>`;
        });
        aplicarFiltrosCategorias();
    } catch (error) { console.error("Error cargando categorías:", error); }
}

async function guardarCategoria(e) {
    e.preventDefault();
    const nombre = document.querySelector("#nombreCategoria")?.value.trim();
    const detalle = document.querySelector("#detalleCategoria")?.value.trim() || null;
    const usuarioRegistro = document.querySelector("#usuarioRegistroCategoria")?.value || "admin";

    if (!nombre) { alert("El nombre es obligatorio"); return; }

    try {
        await fetch(API_CATEGORIAS, {
            method: "POST", headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ nombre, detalle, usuarioRegistro })
        });
        document.querySelector("#formCategoria").reset();
        bootstrap.Modal.getInstance(document.getElementById("modalCategoria")).hide();
        cargarCategorias();
    } catch (error) { alert("Error al guardar: " + error.message); }
}

window.editarCategoria = async function(id) {
    try {
        const res = await fetch(`${API_CATEGORIAS}/${id}`);
        const c = await res.json();
        const form = document.querySelector("#formEditarCategoria");
        form.setAttribute("data-id", c.id);
        document.querySelector("#editarNombreCategoria").value = c.nombre || "";
        document.querySelector("#editarDetalleCategoria").value = c.detalle || "";
        new bootstrap.Modal(document.getElementById("modalEditarCategoria")).show();
    } catch (error) { alert("Error al cargar categoría"); }
}

async function actualizarCategoria(e) {
    e.preventDefault();
    const form = document.querySelector("#formEditarCategoria");
    const id = form.getAttribute("data-id");
    const nombre = document.querySelector("#editarNombreCategoria").value.trim();
    const detalle = document.querySelector("#editarDetalleCategoria").value.trim();

    try {
        const original = await fetch(`${API_CATEGORIAS}/${id}`).then(r => r.json());
        await fetch(`${API_CATEGORIAS}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ ...original, nombre, detalle })
        });
        bootstrap.Modal.getInstance(document.getElementById("modalEditarCategoria")).hide();
        cargarCategorias();
    } catch (error) { alert("Error al actualizar"); }
}

window.toggleEstadoCategoria = async function(id, nuevoEstado) {
    if (!confirm("¿Cambiar estado?")) return;
    try {
        const c = await fetch(`${API_CATEGORIAS}/${id}`).then(r => r.json());
        c.estado = nuevoEstado;
        await fetch(`${API_CATEGORIAS}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(c)
        });
        cargarCategorias();
    } catch (error) { alert("Error al cambiar estado"); }
}

function aplicarFiltrosCategorias() {
    const filtro = document.getElementById("filtroEstado")?.value;
    const busqueda = document.getElementById("buscarNombre")?.value.toLowerCase();
    document.querySelectorAll("#tablaCategorias tbody tr").forEach(row => {
        const estado = row.getAttribute("data-estado");
        const nombre = row.cells[0].textContent.toLowerCase();
        const mostrar = (filtro === "todos" || estado === filtro) && (!busqueda || nombre.includes(busqueda));
        row.style.display = mostrar ? "" : "none";
    });
}

// ========================================================
// === 3. LÓGICA DE CLIENTES =============================
// ========================================================

async function cargarClientes() {
    const tbody = document.querySelector("#tablaClientes tbody");
    if (!tbody) return;
    tbody.innerHTML = "";

    try {
        const res = await fetch(API_CLIENTES);
        if (!res.ok) throw new Error("Error conectando con API Clientes");
        const data = await res.json();

        data.forEach(c => {
            const estadoClase = c.estado ? "bg-success" : "bg-secondary";
            const estadoTexto = c.estado ? "Activo" : "Inactivo";
            const btnToggle = c.estado 
                ? `<button class="btn btn-sm btn-outline-danger ms-1" onclick="toggleEstadoCliente(${c.id}, false)"><i class="bi bi-slash-circle"></i></button>`
                : `<button class="btn btn-sm btn-outline-success ms-1" onclick="toggleEstadoCliente(${c.id}, true)"><i class="bi bi-check-circle"></i></button>`;

            tbody.innerHTML += `
              <tr>
                <td>${c.id}</td>
                <td>${c.nombre || "-"}</td>
                <td>${c.email || "-"}</td>
                <td>${c.telefono || "-"}</td>
                <td>${c.dni || "-"}</td>
                <td>${c.direccion || "-"}</td>
                <td>${c.usuarioRegistro || "Sistema"}</td>
                <td>${c.fechaRegistro ? c.fechaRegistro.split("T")[0] : "-"}</td>
                <td>
                  <button class="btn btn-sm btn-primary" onclick="editarCliente(${c.id})"><i class="bi bi-pencil"></i></button>
                  ${btnToggle}
                  <span class="badge ${estadoClase} ms-1">${estadoTexto}</span>
                </td>
              </tr>`;
        });
    } catch (error) { console.error(error); }
}

async function guardarCliente(e) {
    e.preventDefault();
    const cliente = {
        nombre: document.querySelector("#nombreCliente").value.trim(),
        email: document.querySelector("#emailCliente").value.trim(),
        telefono: document.querySelector("#telefonoCliente").value.trim(),
        dni: document.querySelector("#documentoCliente").value.trim(),
        direccion: document.querySelector("#direccionCliente").value.trim(),
        usuarioRegistro: document.querySelector("#usuarioRegistroCliente").value.trim()
    };

    if (!cliente.nombre || !cliente.dni) { alert("Nombre y DNI obligatorios"); return; }

    try {
        const res = await fetch(API_CLIENTES, {
            method: "POST", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(cliente)
        });
        if (!res.ok) throw new Error(await res.text());
        document.querySelector("#formCliente").reset();
        bootstrap.Modal.getInstance(document.getElementById("modalCliente")).hide();
        cargarClientes();
        alert("Cliente registrado!");
    } catch (error) { alert("Error: " + error.message); }
}

window.editarCliente = async function(id) {
    try {
        const res = await fetch(`${API_CLIENTES}/${id}`);
        const c = await res.json();
        const form = document.querySelector("#formEditarCliente");
        form.setAttribute("data-id", c.id);
        
        document.querySelector("#editarNombreCliente").value = c.nombre || "";
        document.querySelector("#editarEmailCliente").value = c.email || "";
        document.querySelector("#editarTelefonoCliente").value = c.telefono || "";
        document.querySelector("#editarDocumentoCliente").value = c.dni || "";
        document.querySelector("#editarDireccionCliente").value = c.direccion || "";
        
        new bootstrap.Modal(document.getElementById("modalEditarCliente")).show();
    } catch (error) { alert("No se pudo cargar el cliente"); }
}

async function actualizarCliente(e) {
    e.preventDefault();
    const id = document.querySelector("#formEditarCliente").getAttribute("data-id");
    try {
        const original = await fetch(`${API_CLIENTES}/${id}`).then(r => r.json());
        const actualizado = {
            ...original,
            nombre: document.querySelector("#editarNombreCliente").value,
            email: document.querySelector("#editarEmailCliente").value,
            telefono: document.querySelector("#editarTelefonoCliente").value,
            dni: document.querySelector("#editarDocumentoCliente").value,
            direccion: document.querySelector("#editarDireccionCliente").value
        };
        const res = await fetch(`${API_CLIENTES}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(actualizado)
        });
        if(!res.ok) throw new Error(await res.text());
        bootstrap.Modal.getInstance(document.getElementById("modalEditarCliente")).hide();
        cargarClientes();
        alert("Cliente actualizado");
    } catch (error) { alert("Error al actualizar: " + error.message); }
}

window.toggleEstadoCliente = async function(id, nuevoEstado) {
    if(!confirm("¿Cambiar estado del cliente?")) return;
    try {
        const c = await fetch(`${API_CLIENTES}/${id}`).then(r => r.json());
        c.estado = nuevoEstado;
        await fetch(`${API_CLIENTES}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(c)
        });
        cargarClientes();
    } catch (e) { alert("Error cambiando estado"); }
}

// ========================================================
// === 4. LÓGICA DE PRODUCTOS ============================
// ========================================================

async function cargarProductos() {
    const tbody = document.querySelector("#tablaProductos tbody");
    if (!tbody) return;
    tbody.innerHTML = "";

    try {
        const res = await fetch(API_PRODUCTOS);
        if (!res.ok) throw new Error("Error al obtener productos");
        const data = await res.json();

        data.forEach(p => {
            const estadoClase = p.estado ? "bg-success" : "bg-secondary";
            const estadoTexto = p.estado ? "Activo" : "Inactivo";
            const btnToggle = p.estado 
                ? `<button class="btn btn-sm btn-outline-danger ms-1" onclick="toggleEstadoProducto(${p.id}, false)"><i class="bi bi-slash-circle"></i></button>`
                : `<button class="btn btn-sm btn-outline-success ms-1" onclick="toggleEstadoProducto(${p.id}, true)"><i class="bi bi-check-circle"></i></button>`;

            tbody.innerHTML += `
              <tr data-estado="${p.estado ? 'activo' : 'inactivo'}">
                <td>${p.id}</td>
                <td>${p.nombre || "-"}</td>
                <td>${p.sku || "-"}</td>
                <td>${p.categoria || "-"}</td>
                <td>${p.proveedor || "-"}</td>
                <td><span class="badge ${estadoClase}">${estadoTexto}</span></td>
                <td>
                  <button class="btn btn-sm btn-primary" onclick="editarProducto(${p.id})"><i class="bi bi-pencil"></i></button>
                  ${btnToggle}
                </td>
              </tr>`;
        });
    } catch (error) { console.error("Error productos:", error); }
}

async function guardarProducto(e) {
    e.preventDefault();
    const producto = {
        nombre: document.querySelector("#nombreProducto").value.trim(),
        sku: document.querySelector("#skuProducto").value.trim(),
        categoria: document.querySelector("#categoriaProducto").value.trim(),
        proveedor: document.querySelector("#proveedorProducto").value.trim(),
        descripcion: document.querySelector("#descripcionProducto").value.trim(),
        usuarioRegistro: "admin",
        estado: document.querySelector("#estadoProducto").value === "true"
    };

    try {
        const res = await fetch(API_PRODUCTOS, {
            method: "POST", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(producto)
        });
        if(!res.ok) throw new Error(await res.text());
        document.querySelector("#formProducto").reset();
        bootstrap.Modal.getInstance(document.getElementById("modalProducto")).hide();
        cargarProductos();
        alert("Producto guardado!");
    } catch(e) { alert("Error al guardar: " + e.message); }
}

window.editarProducto = async function(id) {
    try {
        const res = await fetch(`${API_PRODUCTOS}/${id}`);
        const p = await res.json();
        const form = document.querySelector("#formEditarProducto");
        form.setAttribute("data-id", p.id);
        
        document.querySelector("#editarProductoId").value = p.id;
        document.querySelector("#editarNombreProducto").value = p.nombre || "";
        document.querySelector("#editarSkuProducto").value = p.sku || "";
        document.querySelector("#editarCategoriaProducto").value = p.categoria || "";
        document.querySelector("#editarProveedorProducto").value = p.proveedor || "";
        document.querySelector("#editarDescripcionProducto").value = p.descripcion || "";
        document.querySelector("#editarEstadoProducto").value = p.estado;

        new bootstrap.Modal(document.getElementById("modalEditarProducto")).show();
    } catch(e) { alert("Error al cargar producto"); }
}

async function actualizarProducto(e) {
    e.preventDefault();
    const id = document.querySelector("#formEditarProducto").getAttribute("data-id");
    try {
        const original = await fetch(`${API_PRODUCTOS}/${id}`).then(r => r.json());
        const actualizado = { 
            ...original,
            nombre: document.querySelector("#editarNombreProducto").value,
            sku: document.querySelector("#editarSkuProducto").value,
            categoria: document.querySelector("#editarCategoriaProducto").value,
            proveedor: document.querySelector("#editarProveedorProducto").value,
            descripcion: document.querySelector("#editarDescripcionProducto").value,
            estado: document.querySelector("#editarEstadoProducto").value === "true"
        };
        const res = await fetch(`${API_PRODUCTOS}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(actualizado)
        });
        if(!res.ok) throw new Error(await res.text());
        bootstrap.Modal.getInstance(document.getElementById("modalEditarProducto")).hide();
        cargarProductos();
        alert("Producto actualizado");
    } catch(e) { alert("Error al actualizar: " + e.message); }
}

window.toggleEstadoProducto = async function(id, nuevoEstado) {
    if(!confirm("¿Cambiar estado?")) return;
    try {
        const p = await fetch(`${API_PRODUCTOS}/${id}`).then(r => r.json());
        p.estado = nuevoEstado;
        await fetch(`${API_PRODUCTOS}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(p)
        });
        cargarProductos();
    } catch(e) { alert("Error al cambiar estado"); }
}

// ========================================================
// === 5. LÓGICA DE PROVEEDORES (CORREGIDA) ==============
// ========================================================
// NOTA: Esta sección fallará silenciosamente hasta que crees
// el Backend de Proveedor (Controller, Repository, Entity)

async function cargarProveedores() {
    const tbody = document.querySelector("#tablaProveedores tbody");
    if (!tbody) return;
    tbody.innerHTML = ""; // Limpia la tabla (por eso la ves vacía)

    try {
        const res = await fetch(API_PROVEEDORES);
        if (!res.ok) return; // Si no hay backend, no hace nada
        const data = await res.json();

        data.forEach(p => {
            const estadoClase = p.estado ? "bg-success" : "bg-secondary";
            const estadoTexto = p.estado ? "Activo" : "Inactivo";
            const btnToggle = p.estado 
                ? `<button class="btn btn-sm btn-outline-danger ms-2" onclick="toggleEstadoProveedor(${p.id}, false)"><i class="bi bi-slash-circle"></i> Inactivar</button>`
                : `<button class="btn btn-sm btn-outline-success ms-2" onclick="toggleEstadoProveedor(${p.id}, true)"><i class="bi bi-check-circle"></i> Activar</button>`;

            // Coincide con las columnas de suppliers.jsp:
            // Nombre | Correo | Teléfono | Dirección | Usuario | Fecha | Editar | Estado
            tbody.innerHTML += `
              <tr data-estado="${p.estado ? 'activo' : 'inactivo'}">
                <td>${p.nombre || "-"}</td>
                <td>${p.email || "-"}</td>
                <td>${p.telefono || "-"}</td>
                <td>${p.direccion || "-"}</td>
                <td>${p.usuarioRegistro || "Sistema"}</td>
                <td>${p.fechaRegistro ? p.fechaRegistro.split("T")[0] : "-"}</td>
                <td class="text-center">
                    <button class="btn btn-sm btn-primary" onclick="editarProveedor(${p.id})"><i class="bi bi-pencil"></i></button>
                </td>
                <td class="text-center">
                    <span class="badge ${estadoClase}">${estadoTexto}</span>
                    ${btnToggle}
                </td>
              </tr>`;
        });
    } catch (e) { console.error("Error proveedores:", e); }
}

async function guardarProveedor(e) {
    e.preventDefault();
    // Inputs del formProveedor
    const proveedor = {
        nombre: document.querySelector("#nombreProveedor").value.trim(),
        email: document.querySelector("#correoProveedor").value.trim(), // ID es correoProveedor
        telefono: document.querySelector("#telefonoProveedor").value.trim(),
        direccion: document.querySelector("#direccionProveedor").value.trim(),
        usuarioRegistro: "admin", 
        estado: true
    };

    try {
        const res = await fetch(API_PROVEEDORES, {
            method: "POST", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(proveedor)
        });
        if(!res.ok) throw new Error("Error en backend");
        
        document.querySelector("#formProveedor").reset();
        bootstrap.Modal.getInstance(document.getElementById("modalProveedor")).hide();
        cargarProveedores();
        alert("Proveedor guardado");
    } catch(e) { alert("Error al guardar proveedor (Falta Backend)"); }
}

window.editarProveedor = async function(id) {
    try {
        const res = await fetch(`${API_PROVEEDORES}/${id}`);
        const p = await res.json();
        const form = document.querySelector("#formEditarProveedor");
        form.setAttribute("data-id", p.id);
        
        // Inputs del formEditarProveedor
        document.querySelector("#editarNombreProveedor").value = p.nombre || "";
        document.querySelector("#editarCorreoProveedor").value = p.email || "";
        document.querySelector("#editarTelefonoProveedor").value = p.telefono || "";
        document.querySelector("#editarDireccionProveedor").value = p.direccion || "";

        new bootstrap.Modal(document.getElementById("modalEditarProveedor")).show();
    } catch(e) { alert("Error al cargar proveedor"); }
}

async function actualizarProveedor(e) {
    e.preventDefault();
    const id = document.querySelector("#formEditarProveedor").getAttribute("data-id");
    try {
        const original = await fetch(`${API_PROVEEDORES}/${id}`).then(r => r.json());
        const actualizado = { ...original,
            nombre: document.querySelector("#editarNombreProveedor").value,
            email: document.querySelector("#editarCorreoProveedor").value,
            telefono: document.querySelector("#editarTelefonoProveedor").value,
            direccion: document.querySelector("#editarDireccionProveedor").value
        };
        const res = await fetch(`${API_PROVEEDORES}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(actualizado)
        });
        if(!res.ok) throw new Error("Error backend");
        bootstrap.Modal.getInstance(document.getElementById("modalEditarProveedor")).hide();
        cargarProveedores();
        alert("Proveedor actualizado");
    } catch(e) { alert("Error al actualizar proveedor"); }
}

window.toggleEstadoProveedor = async function(id, nuevoEstado) {
    if(!confirm("¿Cambiar estado?")) return;
    try {
        const p = await fetch(`${API_PROVEEDORES}/${id}`).then(r => r.json());
        p.estado = nuevoEstado;
        await fetch(`${API_PROVEEDORES}/${id}`, {
            method: "PUT", headers: { "Content-Type": "application/json" },
            body: JSON.stringify(p)
        });
        cargarProveedores();
    } catch(e) { alert("Error estado proveedor"); }
}

// ========================================================
// === 6. INICIALIZACIÓN (TODO EN UNO) ===================
// ========================================================

document.addEventListener("DOMContentLoaded", () => {
    
    // --- CATEGORÍAS ---
    if (document.querySelector("#tablaCategorias")) {
        cargarCategorias();
        document.querySelector("#formCategoria")?.addEventListener("submit", guardarCategoria);
        document.querySelector("#formEditarCategoria")?.addEventListener("submit", actualizarCategoria);
        document.getElementById("filtroEstado")?.addEventListener("change", aplicarFiltrosCategorias);
        document.getElementById("buscarNombre")?.addEventListener("input", aplicarFiltrosCategorias);
    }

    // --- CLIENTES ---
    if (document.querySelector("#tablaClientes")) {
        cargarClientes();
        document.querySelector("#formCliente")?.addEventListener("submit", guardarCliente);
        document.querySelector("#formEditarCliente")?.addEventListener("submit", actualizarCliente);
    }

    // --- PRODUCTOS ---
    if (document.querySelector("#tablaProductos")) {
        cargarProductos();
        document.querySelector("#formProducto")?.addEventListener("submit", guardarProducto);
        document.querySelector("#formEditarProducto")?.addEventListener("submit", actualizarProducto);
    }

    // --- PROVEEDORES ---
    if (document.querySelector("#tablaProveedores")) {
        cargarProveedores();
        document.querySelector("#formProveedor")?.addEventListener("submit", guardarProveedor);
        document.querySelector("#formEditarProveedor")?.addEventListener("submit", actualizarProveedor);
    }
});