# Technical Context: IOE Inventory Management System

## Development Environment
- **Language**: Python 3.7+ (Recommended 3.10+)
- **Framework**: Django 4.2+ (as per requirements.txt)
- **Database**: Supports PostgreSQL (via `psycopg2-binary`), MySQL, or SQLite (for development).
- **Frontend**: Bootstrap 5, Django Crispy Forms, FontAwesome.

## Dependencies (Key Packages)
- `Django`: Core web framework.
- `Pillow`: Image processing for product photos.
- `django-bootstrap5` & `django-crispy-forms`: UI components and form rendering.
- `openpyxl`: Excel import/export functionality (used in member management).
- `qrcode`: Generating QR codes for products or transactions.
- `Faker`: Generating mock data for testing.
- `psutil`: System monitoring and maintenance.

## Deployment Tools
- **WSGI Server**: Gunicorn.
- **Containerization**: Docker & Docker Compose (`Dockerfile`, `docker-compose.yml`, `docker-compose.prod.yml`).
- **Web Server**: Usually Nginx (acting as a reverse proxy in Docker setups).

## Technical Constraints
- Requires a database with `utf8mb4` support for Chinese character compatibility.
- Media and Backup directories must have proper write permissions (`media/`, `backups/`, `temp/`).

## Development Workflow
1. Install dependencies: `pip install -r requirements.txt`.
2. Configure database in `project/settings.py`.
3. Run migrations: `python manage.py migrate`.
4. Create superuser: `python manage.py createsuperuser`.
5. Start development server: `python manage.py runserver`.
