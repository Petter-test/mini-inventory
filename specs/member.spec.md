# Member Module Spec

## Models

### MemberLevel
- `name`: unique CharField(50)
- `discount`: DecimalField(3, 2) - 0 to 1
- `points_threshold`: IntegerField
- `priority`: IntegerField
- `is_default`: BooleanField
- `is_active`: BooleanField

### Member
- `user`: OneToOneField(User) - optional
- `level`: ForeignKey(MemberLevel)
- `name`: CharField(100)
- `phone`: unique CharField(20)
- `gender`: CharField(1) - Choices (M, F, O)
- `birthday`: DateField
- `points`: IntegerField
- `balance`: DecimalField(10, 2)
- `total_spend`: DecimalField(10, 2)
- `purchase_count`: IntegerField
- `member_id`: unique CharField(50)
- `is_active`: BooleanField

### RechargeRecord
- `member`: ForeignKey(Member)
- `amount`: DecimalField(10, 2)
- `actual_amount`: DecimalField(10, 2)
- `payment_method`: CharField(20) - Choices (cash, wechat, alipay, card, other)
- `operator`: ForeignKey(User)

### MemberTransaction
- `member`: ForeignKey(Member)
- `transaction_type`: CharField(20) - Choices (PURCHASE, REFUND, RECHARGE, etc.)
- `points_change`: IntegerField
- `balance_change`: DecimalField(10, 2)
- `description`: CharField(255)

## Features
- **Tiered Discounts**: Automatic discount application based on member level.
- **Points System**: Accumulate points through purchases and redeem them.
- **Prepaid Balance**: Support for account recharging and spending from balance.
- **Activity Tracking**: Detailed transaction logs for every change in points or balance.
- **Profile Management**: Comprehensive member profiles including birthday reminders and age calculation.
