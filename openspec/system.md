# System Specification

<!-- ADDED -->
## Overview
IOE is a comprehensive Inventory Management System built with Django, designed for retail stores, small warehouses, and sales points.

## Core Modules

### 1. Product Management (`inventory.models.product`)
- **Category**: Product categorization.
- **Product**: Core product information (barcode, price, etc.).
- **Color/Size**: Product variations.
- **Supplier/Store**: Supply chain and location management.

### 2. Inventory Management (`inventory.models.inventory`)
- **Inventory**: Real-time stock tracking.
- **InventoryTransaction**: Records of all stock movements.
- **StockAlert**: Low stock notifications.

### 3. Inventory Check (`inventory.models.inventory_check`)
- **InventoryCheck**: Planning and execution of stock audits.
- **InventoryCheckItem**: Detailed items within a check.

### 4. Sales Management (`inventory.models.sales`)
- **Sale**: Records of transactions and payments.
- **SaleItem**: Items sold in each transaction.

### 5. Member Management (`inventory.models.member`)
- **Member**: Customer profiles and balances.
- **MemberLevel**: Loyalty tiers and discounts.
- **RechargeRecord**: Balance top-up history.
- **MemberTransaction**: Point or balance usage.

### 6. System & Logs (`inventory.models.common`)
- **OperationLog**: Audit trails for system actions.
- **SystemConfig**: Global settings.

## Tech Stack
- Backend: Django 3.2+
- Language: Python 3.7+
- Database: MySQL (recommended)
- Deployment: Docker / Docker-compose
<!-- ADDED -->
