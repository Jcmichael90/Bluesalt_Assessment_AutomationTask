Feature: Client Side Delay

  Scenario: Trigger button is visible before clicking
    Given I navigate to the Client Side Delay page
    Then the trigger button should be visible with text "Button Triggering Client Side Logic"
    And the result label should not be visible on the page

  Scenario: Result label appears after clicking the trigger button
    Given I navigate to the Client Side Delay page
    When I click the trigger button
    Then the result label "Data calculated on the client side." should appear within 20 seconds