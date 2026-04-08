Feature: Inventory Management
  As a warehouse operator
  I want to track and manage inventory levels
  So that I can ensure products are in stock

  Scenario: Receive new stock (Inward)
    Given a product "Apple" has an initial stock of 10
    When I record an inward movement of 20 units for "Apple"
    Then the stock of "Apple" should be 30
    And a transaction record for the inward movement should be created

  Scenario: Outward stock movement
    Given a product "Apple" has an initial stock of 30
    When I record an outward movement of 5 units for "Apple"
    Then the stock of "Apple" should be 25

  Scenario: Low stock warning
    Given a product "Orange" has a low stock threshold of 5
    And the current stock of "Orange" is 10
    When the stock of "Orange" decreases by 6
    Then I should receive a low stock alert for "Orange"
