# System Patterns: IOE Inventory Management System

## Architecture
- **Framework**: Django (Python-based web framework).
- **Frontend**: Traditional Django templates (SSR), with some HTML templates for specific forms (`product_form.html`, `product_list.html`).
- **Database**: Django ORM (Default is likely SQLite for dev, but supports MySQL/PostgreSQL).

## Code Organization
- `project/`: Core Django settings and project configuration.
- `inventory/`: Main application containing all business logic.
    - `models/`: Domain models (Product, Category, Sales, Member, etc.) split into logical files.
    - `views/`: View logic, often separated into functional files (barcode, inventory, member, product, sales, report).
    - `services/`: Service layer for complex business operations.
    - `forms/`: Django forms for data validation and UI.
    - `templates/`: HTML templates for rendering.
- `store/`: Possibly for store-specific configurations or a secondary app.

## Key Design Patterns
- **Service Layer Pattern**: Complex business logic is encapsulated in `services/` (e.g., `ali_barcode_service.py`, `services.py`).
- **Model-View-Template (MVT)**: Standard Django pattern for separating concerns.
- **Form-based Validation**: Extensive use of Django forms for handling user input.
- **CBVs (Class-Based Views)**: Used in some parts of the system for generic operations.

## Data Models
- **Product**: Barcode, name, category, price, cost, etc.
- **Member**: Name, level, points, balance, consumption history.
- **Sales**: Sale records linked to products and members.
- **Inventory Check**: Audit logs for stocktaking.
