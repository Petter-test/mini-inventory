# 会员管理功能模块规格说明 (Member Management)

## 概述
会员管理模块负责系统的会员基本信息维护、会员等级定义、会员权益管理以及会员充值记录。

## 核心模型

### 1. 会员等级 (MemberLevel)
- **名称 (name)**: 唯一，如普通会员、白金会员、钻石会员。
- **折扣率 (discount)**: 0.00 到 1.00 之间的十进制数，用于销售优惠计算。
- **升级所需积分 (points_threshold)**: 升级所需的最小积分数。
- **颜色 (color)**: 前端显示的标识颜色（如：blue, green, red）。
- **优先级 (priority)**: 整数。
- **默认等级 (is_active)**: 一个系统应设置一个默认等级。
- **状态 (is_active)**: 布尔值，标识是否启用。
- **时间戳**: 记录创建和更新时间。

### 2. 会员 (Member)
- **用户关联 (user)**: 可选关联系统用户。
- **等级 (level)**: 关联到 `MemberLevel`。
- **基本信息**:
  - 姓名 (name)
  - 手机号 (phone): 唯一标识。
  - 会员号 (member_id): 唯一标识。
  - 性别 (gender): 男、女、其他。
  - 生日 (birthday)
  - 邮箱 (email)
  - 地址 (address)
- **统计信息**:
  - 积分 (points): 整数，默认0。
  - 累计消费 (total_spend): 十进制数。
  - 消费次数 (purchase_count): 整数。
  - 账户余额 (balance): 十进制数，默认0。
- **状态**:
  - 活跃状态 (is_active)
  - 充值会员 (is_recharged): 布尔值标识。
- **时间戳**: 记录创建及更新时间。
- **备注**: 文本字段。

### 3. 会员充值记录 (RechargeRecord)
- **会员 (member)**: 关联到 `Member`。
- **充值金额 (amount)**: 用户账户实际增加金额。
- **实收金额 (actual_amount)**: 后台实际收取的现金。
- **支付方式 (payment_method)**: 现金、微信、支付宝、银行卡、其他。
- **操作员 (operator)**: 关联到系统用户。
- **充值时间 (created_at)**: 记录充值的时间。

### 4. 会员交易记录 (MemberTransaction)
- **会员 (member)**: 关联到 `Member`。
- **交易类型 (transaction_type)**:
  - 消费 (PURCHASE)
  - 退款 (REFUND)
  - 充值 (RECHARGE)
  - 积分变动 (POINTS_EARN/POINTS_REDEEM/POINTS_ADJUST)
  - 余额调整 (BALANCE_ADJUST)
  - 等级变动 (LEVEL_UPGRADE/LEVEL_DOWNGRADE)
- **变动信息**:
  - 积分变动 (points_change): 整数。
  - 余额变动 (balance_change): 十进制数。
- **关联对象**: 可记录关联的订单 ID 或其他对象类型。

## 业务逻辑
- **年龄计算**: 自动根据生日计算当前会员年龄。
- **等级管理**: 根据积分变动自动触发等级变动记录。
- **交易记录**: 每次充值、消费或积分变动均需生成详细的 `MemberTransaction` 记录。
