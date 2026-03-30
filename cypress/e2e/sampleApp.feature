Feature: Sample App Login

  Scenario: Login form elements are visible
    Given I navigate to the Sample App page
    Then the username input should be visible
    And the password input should be visible
    And the login button should be visible with text "Log In"

  Scenario: Login with valid credentials
    Given I navigate to the Sample App page
    When I enter username "test" and password "pwd"
    And I click the login button
    Then the status label should contain "Welcome, test!"
    And the button should show "Log Out"

  Scenario: Login with invalid credentials
    Given I navigate to the Sample App page
    When I enter username "wronguser" and password "wrongpassword"
    And I click the login button
    Then the status label should contain "Invalid username/password"

  Scenario: Logout after successful login
    Given I navigate to the Sample App page
    When I enter username "test" and password "pwd"
    And I click the login button
    Then the status label should contain "Welcome, test!"
    When I click the login button
    Then the status label should contain "User logged out."
    And the button should show "Log In"