Feature: Dynamic Table

  Scenario: Dynamic table displays process information correctly
    Given I navigate to the Dynamic Table page
    Then the task manager table should be visible
    And the table should have a "Name" column header
    And the table should have a "CPU" column header
    And the Chrome process should be listed in the table
    And the Chrome CPU label should be visible below the table
    And the Chrome CPU value in the table should match the yellow label