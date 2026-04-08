Feature: Inventory Check (Stocktaking)
  As a store manager
  I want to perform periodic inventory checks
  So that I can reconcile physical stock with system records

  Scenario: Create a new inventory check plan
    Given I am on the inventory check page
    When I create a new check plan for the "Fruit" category
    Then a new inventory check session should be started

  Scenario: Record physical count and identify discrepancies
    Given an inventory check is in progress for "Apple"
    And the system shows 25 units in stock
    When I record a physical count of 23 units
    Then a discrepancy of -2 units should be recorded
    And the status of the check for "Apple" should be "Discrepancy"

  Scenario: Approve inventory adjustment
    Given there is a pending inventory check with a discrepancy for "Apple"
    When I approve the adjustment
    Then the system stock for "Apple" should be updated to match the physical count
    And the check session should be marked as "Completed"
