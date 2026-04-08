# Sales Module Spec

## Models

### Sale
- `member`: ForeignKey(Member) - optional
- `total_amount`: DecimalField(10, 2)
- `discount_amount`: DecimalField(10, 2)
- `final_amount`: DecimalField(10, 2)
- `points_earned`: IntegerField
- `payment_method`: CharField(20) - Choices (cash, wechat, alipay, card, balance, mixed, other)
- `balance_paid`: DecimalField(10, 2)
- `operator`: ForeignKey(User)
- `remark`: TextField

### SaleItem
- `sale`: ForeignKey(Sale)
- `product`: ForeignKey(Product)
- `quantity`: IntegerField
- `price`: DecimalField(10, 2) - Standard price
- `actual_price`: DecimalField(10, 2) - Price at time of sale
- `subtotal`: DecimalField(10, 2)

## Features
- **Flexible Payments**: Support for cash, digital payments, and member balance.
- **Mixed Payment Support**: Use a combination of member balance and other methods.
- **Inventory Integration**: Automatic stock reduction upon sale completion.
- **Member Integration**: Earn points and apply member-specific discounts automatically.
- **Order Management**: Detailed records of all sales and their individual line items.
- **Pricing**: Track both standard and actual (discounted) pricing for each item.
