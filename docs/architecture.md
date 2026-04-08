# Architecture Design - IOE

## 1. System Architecture
IOE is built on a Monolithic Architecture using the Django framework, following the Model-View-Template (MVT) pattern.

## 2. Technology Stack
- **Backend**: Python 3.7+ / Django 3.2+
- **Database**: MySQL / PostgreSQL (Production), SQLite (Development)
- **Frontend**: Django Templates, Bootstrap
- **Containerization**: Docker & Docker Compose

## 3. Data Model
- **Product**: Core entity for goods.
- **Stock**: Linked to Product, tracks quantity and location.
- **Transaction**: Records every movement of stock.
- **Member**: User-side data for loyalty programs.
- **Sale**: Records POS transactions.

## 4. Component Diagram
- `inventory/`: Main application containing core logic.
- `store/`: Handles sales and POS related functions.
- `project/`: System configuration and settings.

## 5. Security & Performance
- **Auth**: Django's built-in authentication system with custom permissions.
- **Logging**: Comprehensive audit logs for all sensitive operations.
- **Scalability**: Docker-ready for horizontal scaling of the web layer.
