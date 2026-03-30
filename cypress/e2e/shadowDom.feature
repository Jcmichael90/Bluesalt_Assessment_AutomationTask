Feature: Shadow DOM GUID Generator

  Scenario: GUID generator elements are visible
    Given I navigate to the Shadow DOM page
    Then the guid-generator component should exist
    And the Generate button should be visible
    And the Copy button should be visible

  Scenario: Generate a GUID
    Given I navigate to the Shadow DOM page
    And the GUID input field is empty
    When I click the Generate button
    Then the GUID input field should not be empty
    And the GUID should match the pattern "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"

  Scenario: Each generated GUID is unique
    Given I navigate to the Shadow DOM page
    When I click the Generate button
    And I note the current GUID value
    When I click the Generate button
    Then the new GUID should be different from the previous one

  Scenario: Copy GUID to clipboard
    Given I navigate to the Shadow DOM page
    When I click the Generate button
    And I click the Copy button
    Then the GUID input should still hold the generated value