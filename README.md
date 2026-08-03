# ChainSight AI

ChainSight AI is a supply chain management and analytics platform designed to provide visibility into inventory, suppliers, purchase orders, logistics, demand forecasting, and reorder recommendations.

## Overview

The project combines a MySQL database, Python services, FastAPI REST APIs, and a web dashboard to provide a centralized view of supply chain operations.

The platform currently provides:

- Inventory monitoring
- Supplier performance tracking
- Purchase order analysis
- Shipment and logistics tracking
- Demand forecasting
- Inventory reorder recommendations
- Supply chain KPI dashboard

## Architecture

```text
Web Dashboard
      |
      v
FastAPI REST API
      |
      v
Python Service Layer
      |
      v
MySQL Database
      |
      +-- Inventory
      +-- Suppliers
      +-- Orders
      +-- Logistics
      +-- Forecasting
      +-- Reorder