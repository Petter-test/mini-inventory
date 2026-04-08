# Technical Context: IOE Inventory Management System

## Development Stack
- **Framework**: Django 3.2+
- **Language**: Python 3.7+
- **Infrastructure**: Docker support available for local and production deployment (`Dockerfile`, `docker-compose.yml`, `docker-compose.prod.yml`).
- **Dependencies**: Listed in `requirements.txt`.
    - `Django`: Web framework.
    - `mysqlclient`: MySQL database driver.
    - `Pillow`: Image processing for product images.
    - `django-bootstrap4`: Frontend integration.
    - `django-import-export`: Data import and export (likely for members/products).
    - `django-simple-captcha`: Security feature for forms.
    - `qrcode`: For generating QR codes if needed.

## Development Environment
- **Database**: Configured in `project/settings.py`.
- **Media**: Product images are uploaded to the `media/` directory.
- **Static Assets**: CSS, JS, and project assets are stored in `asset/`.
- **Migrations**: Standard Django migrations for database schema changes.

## External Services
- **Barcode Service**: Integration with Alibaba's barcode service (`ali_barcode_service.py`).
