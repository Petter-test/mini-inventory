Feature: Sales Management
  As a cashier
  I want to process customer sales
  So that I can complete transactions and update inventory

  Scenario: Create a sale with multiple items
    Given a customer wants to buy items
    When I add 2 units of "Apple" to the sale
    And I add 1 unit of "Orange" to the sale
    And I complete the payment via "Cash"
    Then a sales record should be created
    And the stock of "Apple" should decrease by 2
    And the stock of "Orange" should decrease by 1

  Scenario: Apply discount to a sale
    Given a sale is being processed for a total of 100.00
    When I apply a 10% discount
    Then the final amount should be 90.00

  Scenario: Process a return
    Given a previous sale of "Apple" exists
    When I process a return for 1 unit of "Apple"
    Then the stock of "Apple" should increase by 1
    And a return record should be created
