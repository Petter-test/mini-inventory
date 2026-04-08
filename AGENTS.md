# AGENTS.md

本文档为开发人员（及 AI 代理）提供项目架构说明、模块划分、技术栈及代码规范指南。

## 1. 项目架构说明

本项目基于 **Django** 框架开发，采用传统的 **MVT (Model-View-Template)** 架构，并在此基础上引入了 **Service 层** 来封装复杂的业务逻辑。

- **Model (模型层)**: 定义数据结构及数据库交互。
- **View (视图层)**: 处理 HTTP 请求，调用 Service 层或直接操作 Model，并返回响应（HTML 或 JSON）。
- **Template (模板层)**: 使用 Django 模板引擎配合 Bootstrap 5 构建前端界面。
- **Service (服务层)**: 位于 `inventory/services/`，用于处理跨模型逻辑、第三方集成及复杂业务计算。

## 2. 模块划分

项目主要逻辑集中在 `inventory` 应用中：

- `inventory/models/`: 数据模型定义（商品、库存、销售、会员等）。
- `inventory/views/`: 视图处理函数，按功能拆分为 `views_barcode.py`, `views_category.py`, `views_report.py` 等。
- `inventory/services/`: 业务逻辑封装（如 `inventory_service.py`, `member_service.py`）。
- `inventory/forms/`: Django 表单定义。
- `inventory/templates/`: 前端 HTML 模板。
- `project/`: 项目全局配置（`settings.py`, `urls.py`）。

## 3. 技术栈

- **后端**: Python 3.7+, Django 4.2+
- **数据库**: PostgreSQL (生产环境), SQLite (开发环境可选)
- **前端**: Bootstrap 5, django-crispy-forms, JavaScript
- **部署**: Docker, Gunicorn, Nginx
- **核心依赖**:
    - `Pillow`: 图片处理
    - `openpyxl`: Excel 数据导出
    - `qrcode`: 条码/二维码生成
    - `django-bootstrap5`: 前端样式集成

## 4. 代码规范

### 4.1 Python 编码风格
- 遵循 **PEP 8** 规范。
- 变量名、函数名使用小写下划线命名法（`snake_case`）。
- 类名使用大驼峰命名法（`PascalCase`）。

### 4.2 Django 开发规范
- **逻辑分层**: 简单的 CRUD 逻辑可直接在 View 中完成，复杂的业务逻辑必须封装在 `services/` 中。
- **数据库操作**: 优先使用 Django ORM。避免在循环中进行数据库查询，使用 `select_related` 和 `prefetch_related` 优化性能。
- **异常处理**: 使用项目自定义异常（见 `inventory/exceptions/`）。

### 4.3 模板与样式
- 使用 `django-bootstrap5` 标签渲染表单。
- 保持模板简洁，逻辑尽量放在 View 或 Template Tags 中。

### 4.4 日志与审计
- 关键业务操作（如库存调整、会员充值）应记录至 `OperationLog`。
