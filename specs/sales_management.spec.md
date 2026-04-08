# 销售管理功能模块规格说明 (Sales Management)

## 概述
销售管理模块负责系统的前台收银、订单生成、折扣计算、会员积分增加以及库存自动扣减。

## 核心模型

### 1. 销售单 (Sale)
- **会员 (member)**: 关联到 `Member`，支持匿名购买（可为空）。
- **总金额 (total_amount)**: 所有明细小计之和。
- **折扣金额 (discount_amount)**: 单据级别的总折扣。
- **实付金额 (final_amount)**: `total_amount - discount_amount`。
- **获得积分 (points_earned)**: 整数。
- **支付方式 (payment_method)**:
  - 现金 (cash)
  - 微信 (wechat)
  - 支付宝 (alipay)
  - 银行卡 (card)
  - 账户余额 (balance)
  - 混合支付 (mixed)
- **余额支付 (balance_paid)**: 若使用余额支付，记录该金额。
- **操作员 (operator)**: 关联到系统用户。
- **时间**: 创建时间。
- **备注**: 文本字段。

### 2. 销售明细 (SaleItem)
- **销售单 (sale)**: 关联到 `Sale`。
- **商品 (product)**: 关联到 `Product`。
- **数量 (quantity)**: 整数，必须大于0。
- **标准售价 (price)**: 商品当前的挂牌价格。
- **实际售价 (actual_price)**: 经过会员折扣或手动改价后的价格。
- **小计 (subtotal)**: `quantity * actual_price`。

## 业务逻辑
- **数量校验**: 销售数量必须大于0。
- **金额自动计算**:
  - 保存 `SaleItem` 时，自动计算 `subtotal`。
  - 保存 `SaleItem` 时，自动重新计算 `Sale` 的 `total_amount`。
  - 保存 `Sale` 时，自动根据 `total_amount` 和 `discount_amount` 计算 `final_amount`。
- **库存自动扣减**:
  - 当保存 `SaleItem` 时，自动触发库存更新。
  - 使用 `update_inventory` 方法，将库存减少 `quantity`。
  - 交易类型记录为 `OUT`。
- **会员权益**:
  - 若关联会员，可根据会员等级计算 `actual_price`（通常由前端或视图层处理）。
  - 若关联会员，根据实付金额计算并增加会员积分（由视图层处理）。
- **支付处理**:
  - 若支付方式为 `balance` 或 `mixed`，需扣减会员余额。
