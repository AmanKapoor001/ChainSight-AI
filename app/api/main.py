from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.inventory.inventory_service import (
    get_inventory_summary,
    get_all_inventory
)
from app.supplier.supplier_service import get_supplier_summary
from app.orders.order_service import get_purchase_order_summary
from app.logistics.logistics_service import get_shipment_summary
from app.forecasting.forecast_service import get_forecast_summary
from app.reorder.reorder_service import get_reorder_summary


app = FastAPI(
    title="ChainSight AI API",
    description="Supply Chain Management and Analytics API",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://127.0.0.1:5500", "http://localhost:5500"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def home():
    return {
        "application": "ChainSight AI API",
        "status": "running",
        "message": "ChainSight AI API is working"
    }


@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "database": "connected"
    }


@app.get("/inventory/summary")
def inventory_summary():
    return get_inventory_summary()

@app.get("/inventory")
def inventory():
    return get_all_inventory()


@app.get("/suppliers/summary")
def supplier_summary():
    return get_supplier_summary()


@app.get("/orders/purchase/summary")
def purchase_order_summary():
    return get_purchase_order_summary()


@app.get("/logistics/summary")
def logistics_summary():
    return get_shipment_summary()


@app.get("/forecast/summary")
def forecast_summary():
    return get_forecast_summary()


@app.get("/reorder/summary")
def reorder_summary():
    return get_reorder_summary()