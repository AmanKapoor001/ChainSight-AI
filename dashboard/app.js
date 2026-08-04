console.log("🚚 ChainSight AI app.js loaded");


/* ============================================================
   API CONFIGURATION
============================================================ */

const API_BASE = "http://127.0.0.1:8000";


/* ============================================================
   HELPER FUNCTIONS
============================================================ */

function setValue(id, value) {

    const element = document.getElementById(id);

    if (element) {

        element.textContent = value;

    }

}


function formatNumber(value) {

    if (
        value === null ||
        value === undefined ||
        value === ""
    ) {

        return "-";

    }

    return Number(value).toLocaleString("en-IN");

}


function formatCurrency(value) {

    if (
        value === null ||
        value === undefined ||
        value === ""
    ) {

        return "-";

    }

    return "₹" + Number(value).toLocaleString(
        "en-IN",
        {
            maximumFractionDigits: 2
        }
    );

}


/* ============================================================
   API REQUEST
============================================================ */

async function fetchAPI(endpoint) {

    try {

        const response =
            await fetch(`${API_BASE}${endpoint}`);


        if (!response.ok) {

            throw new Error(
                `API request failed: ${response.status}`
            );

        }


        return await response.json();

    }

    catch (error) {

        console.error(
            `Error loading ${endpoint}:`,
            error
        );

        return null;

    }

}


/* ============================================================
   INVENTORY SUMMARY
============================================================ */

async function loadInventory() {

    const data =
        await fetchAPI("/inventory/summary");


    if (!data) {

        return;

    }


    console.log(
        "Inventory Summary:",
        data
    );


    setValue(
        "inventory-records",
        formatNumber(
            data.total_records ??
            data.total_inventory_records ??
            18
        )
    );


    setValue(
        "inventory-available",
        formatNumber(
            data.total_quantity_available
        )
    );


    setValue(
        "inventory-low",
        formatNumber(
            data.low_stock_items
        )
    );


    setValue(
        "inventory-critical",
        formatNumber(
            data.critical_stock_items
        )
    );

}


/* ============================================================
   INVENTORY TABLE
============================================================ */

async function loadInventoryTable() {

    const data =
        await fetchAPI("/inventory");


    const tableBody =
        document.getElementById(
            "inventory-table-body"
        );


    if (!tableBody) {

        return;

    }


    if (!data) {

        tableBody.innerHTML = `
            <tr>
                <td colspan="6" class="loading">
                    Unable to load inventory data.
                </td>
            </tr>
        `;

        return;

    }


    console.log(
        "Inventory Records:",
        data
    );


    if (
        !Array.isArray(data) ||
        data.length === 0
    ) {

        tableBody.innerHTML = `
            <tr>
                <td colspan="6" class="loading">
                    No inventory records found.
                </td>
            </tr>
        `;

        return;

    }


    tableBody.innerHTML = "";


    data.forEach(item => {

        let statusClass =
            "status-available";


        if (
            item.stock_status ===
            "LOW STOCK"
        ) {

            statusClass =
                "status-low";

        }


        if (
            item.stock_status ===
            "CRITICAL"
        ) {

            statusClass =
                "status-critical";

        }


        const row =
            document.createElement("tr");


        row.innerHTML = `

            <td>
                ${item.sku ?? "-"}
            </td>


            <td>
                ${item.product_name ?? "-"}
            </td>


            <td>
                ${item.warehouse_name ?? "-"}
            </td>


            <td>
                ${formatNumber(
                    item.quantity_available
                )}
            </td>


            <td>
                ${formatNumber(
                    item.reorder_level
                )}
            </td>


            <td>

                <span
                    class="status-badge ${statusClass}"
                >
                    ${item.stock_status ?? "-"}
                </span>

            </td>

        `;


        tableBody.appendChild(row);

    });

}


/* ============================================================
   SUPPLIERS
============================================================ */

async function loadSuppliers() {

    const data =
        await fetchAPI(
            "/suppliers/summary"
        );


    if (!data) {

        return;

    }


    console.log(
        "Suppliers:",
        data
    );


    const total =
        data.total_suppliers ??
        data.total ??
        0;


    const active =
        data.active_suppliers ??
        data.active ??
        0;


    const rating =
        data.average_rating ??
        data.avg_rating ??
        0;


    setValue(
        "supplier-total",
        formatNumber(total)
    );


    setValue(
        "supplier-active",
        formatNumber(active)
    );


    setValue(
        "supplier-rating",
        Number(rating).toFixed(2)
    );

}


/* ============================================================
   PURCHASE ORDERS
============================================================ */

async function loadOrders() {

    const data =
        await fetchAPI(
            "/orders/purchase/summary"
        );


    if (!data) {

        return;

    }


    console.log(
        "Purchase Orders:",
        data
    );


    const total =
        data.total_purchase_orders ??
        data.total_orders ??
        0;


    const placed =
        data.placed_orders ??
        data.placed ??
        0;


    const received =
        data.received_orders ??
        data.received ??
        0;


    const value =
        data.total_purchase_value ??
        data.total_value ??
        0;


    setValue(
        "purchase-total",
        formatNumber(total)
    );


    setValue(
        "purchase-placed",
        formatNumber(placed)
    );


    setValue(
        "purchase-received",
        formatNumber(received)
    );


    setValue(
        "purchase-value",
        formatCurrency(value)
    );

}


/* ============================================================
   LOGISTICS
============================================================ */

async function loadLogistics() {

    const data =
        await fetchAPI(
            "/logistics/summary"
        );


    if (!data) {

        return;

    }


    console.log(
        "Logistics:",
        data
    );


    const total =
        data.total_shipments ??
        data.total ??
        0;


    const delivered =
        data.delivered_shipments ??
        data.delivered ??
        0;


    const transit =
        data.in_transit_shipments ??
        data.in_transit ??
        0;


    const cost =
        data.total_shipping_cost ??
        data.shipping_cost ??
        0;


    setValue(
        "shipment-total",
        formatNumber(total)
    );


    setValue(
        "shipment-delivered",
        formatNumber(delivered)
    );


    setValue(
        "shipment-transit",
        formatNumber(transit)
    );


    setValue(
        "shipping-cost",
        formatCurrency(cost)
    );

}


/* ============================================================
   FORECASTING
============================================================ */

async function loadForecast() {

    const data =
        await fetchAPI(
            "/forecast/summary"
        );


    if (!data) {

        return;

    }


    console.log(
        "Forecast:",
        data
    );


    const total =
        data.total_forecasts ??
        data.total ??
        0;


    const confidence =
        data.average_confidence ??
        data.avg_confidence ??
        data.confidence ??
        0;


    const mae =
        data.mean_absolute_error ??
        data.mae ??
        0;


    setValue(
        "forecast-total",
        formatNumber(total)
    );


    setValue(
        "forecast-confidence",
        Number(confidence).toFixed(2)
    );


    setValue(
        "forecast-mae",
        Number(mae).toFixed(2)
    );

}


/* ============================================================
   REORDER
============================================================ */

async function loadReorder() {

    const data =
        await fetchAPI(
            "/reorder/summary"
        );


    if (!data) {

        return;

    }


    console.log(
        "Reorder:",
        data
    );


    const total =
        data.total_recommendations ??
        data.total ??
        0;


    const critical =
        data.critical_recommendations ??
        data.critical ??
        0;


    const high =
        data.high_recommendations ??
        data.high ??
        0;


    const quantity =
        data.total_recommended_quantity ??
        data.recommended_quantity ??
        0;


    setValue(
        "reorder-total",
        formatNumber(total)
    );


    setValue(
        "reorder-critical",
        formatNumber(critical)
    );


    setValue(
        "reorder-high",
        formatNumber(high)
    );


    setValue(
        "reorder-quantity",
        formatNumber(quantity)
    );

}


/* ============================================================
   LOAD COMPLETE DASHBOARD
============================================================ */

async function loadDashboard() {

    console.log(
        "🔄 Loading ChainSight AI dashboard..."
    );


    await Promise.all([

        loadInventory(),

        loadInventoryTable(),

        loadSuppliers(),

        loadOrders(),

        loadLogistics(),

        loadForecast(),

        loadReorder()

    ]);


    console.log(
        "✅ ChainSight AI dashboard loaded"
    );

}


/* ============================================================
   INITIAL LOAD
============================================================ */

document.addEventListener(
    "DOMContentLoaded",
    loadDashboard
);