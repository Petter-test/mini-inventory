Feature: Member Management
  As a store manager
  I want to manage member information and loyalty points
  So that I can improve customer retention

  Scenario: Register a new member
    Given I am on the member registration page
    When I register a member with name "John Doe" and phone "12345678"
    Then "John Doe" should be added to the member list

  Scenario: Earn points from purchase
    Given a member "John Doe" has 100 points
    When "John Doe" makes a purchase worth 50.00
    And the point conversion rate is 1 point per 1.00 spent
    Then "John Doe" should have 150 points

  Scenario: Use account balance for payment
    Given a member "John Doe" has a balance of 200.00
    When "John Doe" makes a purchase of 50.00 using "Balance"
    Then "John Doe" should have 150.00 remaining in their balance
