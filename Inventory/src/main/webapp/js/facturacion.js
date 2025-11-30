/**
 * 
 */
document.addEventListener("DOMContentLoaded", function () {
    const productsTableBody = document.querySelector("#productsTable tbody");
    const addProductBtn = document.getElementById("addProductBtn");
    const billingForm = document.getElementById("billingForm");
    const subtotalDisplay = document.querySelector("span:nth-of-type(1)");
    const taxesDisplay = document.querySelector("span:nth-of-type(2)");
    const totalDisplay = document.querySelector("span:nth-of-type(3)");

    let productCount = 0;
    const TAX_RATE = 0.18; // 18% para el IGV

    function updateCalculations() {
        let subtotal = 0;
        const rows = productsTableBody.querySelectorAll("tr");

        rows.forEach(row => {
            const quantityInput = row.querySelector("input[type='number']");
            const priceInput = row.querySelector("input[type='text']");
            const subtotalInput = row.querySelector("td:nth-child(4) input");

            const quantity = parseFloat(quantityInput.value) || 0;
            const price = parseFloat(priceInput.value) || 0;

            const rowSubtotal = quantity * price;
            subtotalInput.value = rowSubtotal.toFixed(2);
            subtotal += rowSubtotal;
        });

        const taxes = subtotal * TAX_RATE;
        const total = subtotal + taxes;

        subtotalDisplay.textContent = `$${subtotal.toFixed(2)}`;
        taxesDisplay.textContent = `$${taxes.toFixed(2)}`;
        totalDisplay.textContent = `$${total.toFixed(2)}`;
    }

    // Agregar nueva fila de producto
    addProductBtn.addEventListener("click", function() {
        productCount++;
        const newRow = document.createElement("tr");
        newRow.innerHTML = `
            <td>
                <select class="form-select product-select" required>
                    <option value="">Selecciona un producto</option>
                    <option value="1" data-price="1200.00">Laptop Gamer</option>
                    <option value="2" data-price="150.00">Teclado Mecánico</option>
                    <option value="3" data-price="50.00">Mouse Inalámbrico</option>
                </select>
            </td>
            <td><input type="number" class="form-control quantity-input" value="1" min="1" required></td>
            <td><input type="text" class="form-control price-input" disabled></td>
            <td><input type="text" class="form-control subtotal-input" disabled></td>
            <td>
                <button class="btn btn-danger btn-sm remove-btn" type="button"><i class="bi bi-trash"></i></button>
            </td>
        `;
        productsTableBody.appendChild(newRow);

        // Añadir listeners para la nueva fila
        const productSelect = newRow.querySelector(".product-select");
        const quantityInput = newRow.querySelector(".quantity-input");
        const priceInput = newRow.querySelector(".price-input");
        const removeBtn = newRow.querySelector(".remove-btn");

        productSelect.addEventListener("change", function() {
            const selectedOption = productSelect.options[productSelect.selectedIndex];
            priceInput.value = selectedOption.getAttribute("data-price") || "0.00";
            updateCalculations();
        });

        quantityInput.addEventListener("input", updateCalculations);
        removeBtn.addEventListener("click", function() {
            newRow.remove();
            updateCalculations();
        });

        // Actualizar el cálculo inicial
        updateCalculations();
    });

    // Eliminar la fila de ejemplo y añadir listeners
    const exampleRow = productsTableBody.querySelector("tr");
    if (exampleRow) {
        exampleRow.querySelector(".remove-btn").addEventListener("click", function() {
            exampleRow.remove();
            updateCalculations();
        });
        const priceInput = exampleRow.querySelector(".price-input");
        const subtotalInput = exampleRow.querySelector(".subtotal-input");
        priceInput.value = "1200.00";
        subtotalInput.value = "1200.00";
    }

    // Actualizar cálculos iniciales
    updateCalculations();

    // Manejar el envío del formulario (para la generación de la factura)
    billingForm.addEventListener("submit", function(event) {
        event.preventDefault();
        alert("¡Factura generada con éxito!");
        // Aquí iría la lógica para enviar la información al servidor
        // y generar el PDF, guardar la factura, etc.
    });
});