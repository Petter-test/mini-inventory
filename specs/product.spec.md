# Product Module Spec

## Models

### Category
- `name`: unique CharField(100)
- `description`: TextField
- `is_active`: BooleanField
- `created_at`: DateTimeField (auto_now_add)
- `updated_at`: DateTimeField (auto_now)

### Product
- `barcode`: unique CharField(100)
- `name`: CharField(200)
- `category`: ForeignKey(Category)
- `description`: TextField
- `price`: DecimalField(10, 2) - must be >= 0
- `cost`: DecimalField(10, 2) - must be >= 0
- `image`: ImageField
- `specification`: CharField(200)
- `manufacturer`: CharField(200)
- `color`: CharField(20) - Choices
- `size`: CharField(10) - Choices
- `is_active`: BooleanField
- `created_at`: DateTimeField (auto_now_add)
- `updated_at`: DateTimeField (auto_now)

### ProductImage
- `product`: ForeignKey(Product)
- `image`: ImageField
- `thumbnail`: CharField(255)
- `alt_text`: CharField(255)
- `order`: IntegerField
- `is_primary`: BooleanField

### ProductBatch
- `product`: ForeignKey(Product)
- `batch_number`: CharField(100)
- `production_date`: DateField
- `expiry_date`: DateField
- `quantity`: IntegerField
- `cost_price`: DecimalField(10, 2)
- `supplier`: ForeignKey(Supplier)
- `remarks`: TextField

## Features
- **Barcode Integration**: Integrated with Alibaba's barcode service to fetch product details.
- **Batch Management**: Track stock by specific production and expiry dates.
- **Image Handling**: Supports multiple images per product with one primary image.
- **Categorization**: Easy grouping and organization of products.
- **Validation**: Ensures financial data (price, cost) is valid before saving.
