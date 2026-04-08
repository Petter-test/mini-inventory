# System Patterns: IOE Inventory Management System

## High-Level Architecture
The system follows the standard **Django MVT (Model-View-Template)** architecture.

- **Models**: Defined in `inventory/models/`, split into logical domains (product, inventory, sales, member, etc.).
- **Views**: Located in `inventory/views/`, handling business logic and request processing.
- **Templates**: Stored in `inventory/templates/`, using Django Template Language and Bootstrap 5 for the UI.

## Key Technical Patterns

### Domain-Driven Structure
The main application logic resides in the `inventory` app, but it is internally organized by domain:
- `inventory/models/`: `product.py`, `inventory.py`, `sales.py`, `member.py`, `common.py`.
- `inventory/views/`: Subdirectories and specialized files like `views_barcode.py`, `views_category.py`, etc., although many core views are now in `inventory/views/` (e.g., `member.py`, `product.py`).

### Service Layer
The project utilizes a service layer (`inventory/services.py`, `inventory/ali_barcode_service.py`) to encapsulate complex business logic outside of views, promoting reusability and testability.

### Utilities
- `inventory/utils/`: Contains helper functions and shared logic.
- `inventory/templatetags/`: Custom template filters and tags for UI enhancements.

### API Integration
- Supports external barcode lookup services (e.g., Alibaba Barcode Service).
- Provides internal AJAX APIs for dynamic UI updates (e.g., member search, barcode lookup).

## Data Flow
1. **Request**: User interacts with a template (e.g., adds a product to a sale).
2. **View**: The corresponding view in `inventory/views/` receives the request.
3. **Logic**: View calls services or directly interacts with models in `inventory/models/`.
4. **Database**: Models perform CRUD operations on the database (PostgreSQL/MySQL/SQLite).
5. **Response**: View renders a template or returns JSON, which is then displayed to the user.

## Design Decisions
- **Modularity**: Using a single `inventory` app but splitting models and views into separate files for better maintainability.
- **Responsive UI**: Bootstrap 5 ensures the system is usable on various devices.
- **Robustness**: Inclusion of comprehensive operation logs and automated backups.
