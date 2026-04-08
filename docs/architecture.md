# IOE 库存管理系统 架构文档

## 1. 技术栈
- **后端框架**: Django 4.2 (Python 3.7+)
- **数据库**: SQLite3 (默认开发配置), 支持 MySQL (生产推荐)
- **前端技术**: Django Templates, Bootstrap 5, jQuery
- **表单处理**: django-crispy-forms, crispy-bootstrap5, django-widget-tweaks
- **部署方式**: Docker, Docker Compose, Gunicorn/Nginx

## 2. 系统架构
系统采用经典的 Django MVT (Model-View-Template) 架构，并进行了模块化重构以提高可维护性。

### 2.1 目录结构
```
.
├── inventory/              # 主应用目录
│   ├── models/             # 领域模型 (分文件存储)
│   │   ├── product.py      # 商品、分类、供应商
│   │   ├── inventory.py    # 库存、交易记录
│   │   ├── sales.py        # 销售单、销售明细
│   │   └── member.py       # 会员、等级、充值
│   ├── views/              # 视图逻辑 (分模块存储)
│   ├── services/           # 业务服务层 (如条码识别、备份服务)
│   ├── forms/              # Django 表单
│   ├── templates/          # HTML 模板
│   ├── static/             # 静态资源 (JS, CSS, Images)
│   └── urls.py             # 路由配置
├── project/                # 项目配置目录 (部分设置及目录创建逻辑)
├── db/                     # 数据库文件存放处
├── logs/                   # 系统日志
├── media/                  # 用户上传媒体文件 (如商品图片)
├── backups/                # 系统自动备份文件
└── manage.py               # Django 管理脚本
```

## 3. 核心领域模型 (Domain Models)
- **Product (商品)**: 核心实体，关联 Category 和 Supplier。
- **Inventory (库存)**: 与 Product 一一对应，维护当前数量及预警线。
- **InventoryTransaction (库存交易)**: 记录所有库存变动（入库、出库、调整）。
- **Sale (销售单)**: 记录交易总额、实付金额、支付方式及关联会员。
- **SaleItem (销售明细)**: 关联 Sale 和 Product，记录单项商品的销售数量和价格。
- **Member (会员)**: 记录会员基础信息、积分、余额及等级。

## 4. 关键设计模式与逻辑
- **模型驱动更新**: 在 `SaleItem.save()` 中自动触发 `update_inventory` 逻辑，确保销售与库存同步。
- **视图解耦**: 视图函数根据功能模块拆分到 `inventory/views/` 目录下，通过 `inventory/urls.py` 统一路由。
- **中间件**: `ExceptionMiddleware` 用于全局捕获异常并记录日志或返回友好提示。
- **服务层**: 复杂的第三方对接（如 `ali_barcode_service.py`）封装在 services 层，保持视图简洁。

## 5. 安全与权限
- 使用 Django 内置的 `auth` 系统。
- 自定义权限（如 `can_checkin_item`, `can_manage_backup`）通过权限组分配给不同角色的用户。
- 敏感配置通过环境变量管理（如 `SECRET_KEY`, `DEBUG`）。

## 6. 数据备份机制
- 系统集成了备份服务，支持将数据库内容导出为 JSON/SQL 格式并存储在 `backups/` 目录。
- 允许管理员通过 Web 界面手动触发备份或执行历史备份还原。
