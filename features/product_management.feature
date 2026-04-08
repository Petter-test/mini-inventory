Feature: Product Management
  As a store manager
  I want to manage product information
  So that I can keep the product catalog up to date

  Scenario: Add a new product
    Given I am logged in as an administrator
    When I navigate to the add product page
    And I enter product details:
      | Name       | Barcode      | Category | Price |
      | Apple      | 1234567890   | Fruit    | 5.00  |
    And I save the product
    Then the product "Apple" should be visible in the product list
    And the product "Apple" should have barcode "1234567890"

  Scenario: Edit an existing product
    Given there is a product "Apple" with price "5.00"
    When I edit the product "Apple"
    And I change the price to "6.00"
    And I save the product
    Then the product "Apple" should have price "6.00"

  Scenario: View product list
    Given multiple products exist in the system
    When I view the product list
    Then I should see all the registered products
