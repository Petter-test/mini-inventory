# Design

## 1. System Architecture
IOE is a web-based application built with the **Django** framework, following the Model-Template-View (MTV) pattern.

- **Backend**: Django 3.2+ (Python 3.7+)
- **Frontend**: Django Templates with HTML/CSS/JavaScript (integrated with product_form.html, product_list.html, etc.)
- **Database**: Supports MySQL and other databases compatible with Django ORM.
- **Deployment**: Docker-ready with `docker-compose`.

## 2. Data Models (Refactored Structure)
The models are organized under `inventory/models/`:

### 2.1 Product Module (`inventory/models/product.py`)
- `Product`: Main product entity.
- `Category`: Product classification.
- `Color`, `Size`: Product specifications.
- `Store`: Physical store locations.

### 2.2 Inventory Module (`inventory/models/inventory.py`)
- `Inventory`: Tracks quantity of products in stores.
- `InventoryTransaction`: Records every stock movement.
- `StockAlert`: Configuration for low-stock notifications.

### 2.3 Sales Module (`inventory/models/sales.py`)
- `Sale`: Records overall sale transaction.
- `SaleItem`: Individual items within a sale.

### 2.4 Member Module (`inventory/models/member.py`)
- `Member`: Customer profiles.
- `MemberLevel`: Loyalty levels and discount rules.
- `RechargeRecord`: Financial history for member accounts.

### 2.5 Stocktake Module (`inventory/models/inventory_check.py`)
- `InventoryCheck`: Stocktake plan and status.
- `InventoryCheckItem`: Discrepancy tracking for specific items.

## 3. Key Services (`inventory/services.py`)
- Barcode service for scanning and identifying products.
- Inventory update logic to handle concurrent transactions.
- Reporting engine for data visualization.

## 4. API & Views
- Views are categorized by functionality: `views_barcode.py`, `views_category.py`, `views_inventory_check.py`, `views_report.py`, `views_system.py`.
