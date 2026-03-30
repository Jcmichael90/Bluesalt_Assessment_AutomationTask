Feature: Alerts

  Scenario: Alert, Confirm and Prompt buttons are displayed

  Given I navigate to the Alerts page
    Then the Alert button should be visible
    And the Confirm button should be visible
    And the Prompt button should be visible
    When I click the Alert button
    Then the alert dialog should be accepted
    When I accept the confirm dialog
    And I click the Confirm button
    Then the Confirm button should still be visible
    When I dismiss the confirm dialog
    And I click the Confirm button
    Then the Confirm button should still be visible
    When I respond to the prompt with "MyCustomResponse"
    And I click the Prompt button
    Then the Prompt button should still be visible
    When I cancel the prompt dialog
    And I click the Prompt button
    Then the Prompt button should still be visible