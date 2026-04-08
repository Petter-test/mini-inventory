# 库存管理功能模块规格说明 (Inventory Management)

## 概述
库存管理模块负责系统中的库存实时同步、库存预警以及定期盘点功能。

## 核心模型

### 1. 库存 (Inventory)
- **商品 (product)**: 与商品模型一对一关联。
- **库存数量 (quantity)**: 整数，默认0。
- **预警数量 (warning_level)**: 整数，默认10。
- **低库存预警 (is_low_stock)**: 属性方法，判断 `quantity <= warning_level`。
- **时间戳**: 记录创建和更新时间。

### 2. 库存交易记录 (InventoryTransaction)
- **商品 (product)**: 关联到 `Product`。
- **交易类型 (transaction_type)**:
  - 入库 (IN)
  - 出库 (OUT)
  - 调整 (ADJUST)
- **数量 (quantity)**: 记录变动数量的绝对值。
- **操作员 (operator)**: 关联到系统用户。
- **备注 (notes)**: 文本字段。
- **时间**: 记录变动时间。

### 3. 库存预警 (StockAlert)
- **商品 (product)**: 关联到 `Product`。
- **预警类型 (alert_type)**:
  - 低库存 (low_stock)
  - 即将过期 (expiring)
  - 库存过量 (overstock)
- **状态 (is_active)**: 布尔值，标识预警是否已激活。
- **时间**: 记录创建时间和解决时间。

### 4. 库存盘点 (InventoryCheck)
- **名称/描述**: 盘点任务的基本信息。
- **状态 (status)**:
  - 草稿 (draft)
  - 盘点中 (in_progress)
  - 已完成 (completed)
  - 已审核 (approved)
  - 已取消 (cancelled)
- **责任人**: 创建人、审核人。
- **时间**: 记录创建、更新、完成及审核时间。

### 5. 盘点明细 (InventoryCheckItem)
- **关联盘点单 (inventory_check)**: 关联到 `InventoryCheck`。
- **商品 (product)**: 每个盘点单内商品唯一。
- **系统数量 (system_quantity)**: 盘点开始时的库存数量。
- **实际数量 (actual_quantity)**: 实际盘点出的数量。
- **差异 (difference)**: 自动计算 `actual_quantity - system_quantity`。
- **盘点信息**: 盘点人及盘点时间。

## 业务逻辑
- **库存检查**: `check_inventory(product, quantity)` 确认库存是否充足。
- **库存更新**: `update_inventory(product, quantity, transaction_type, operator, notes)`
  - 自动增减库存。
  - 自动记录交易记录。
  - 校验库存不为负数。
- **权限管理**: 定义了细粒度的权限，包括查看、添加、修改、删除、导出、导入、分配、入库、出库、调整等。
- **盘点逻辑**: 在保存盘点明细时，如果设置了实际数量，则自动计算与系统数量的差异。
