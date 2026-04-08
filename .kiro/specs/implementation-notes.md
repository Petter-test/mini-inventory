# Implementation Notes

## 1. Setup Instructions
### Prerequisites
- Python 3.7+
- MySQL (or other Django-supported DB)
- Pip (Python package manager)

### Installation
```bash
pip install -r requirements.txt
```

### Initialization
```bash
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

## 2. Docker Deployment
The system includes `Dockerfile` and `docker-compose.yml` for containerized deployment.
- `docker-compose.yml`: For development/general use.
- `docker-compose.prod.yml`: For production environments.

## 3. Data Mocking
Use `generate_mock_data.py` to populate the database with test data for development and demonstration purposes.

## 4. Key Configurations
- `project/settings.py`: Main configuration file for Django.
- `.env`: Environment variables (see `.env.template` for required keys).

## 5. Known Issues / Maintenance
- The `inventory/models.py` file is currently a transition file and should eventually be removed once all references are updated to the refactored model files in `inventory/models/`.
