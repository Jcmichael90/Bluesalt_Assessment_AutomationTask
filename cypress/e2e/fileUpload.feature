Feature: File Upload

  Scenario: File upload page elements are visible
    Given I navigate to the File Upload page
    Then the page heading "File Upload" should be visible
    And the drag and drop zone should be visible inside the iframe
    And the Browse files button should be visible inside the iframe

  Scenario: Upload a file using the file input
    Given I navigate to the File Upload page
    When I upload the file "example.json" using the file input
    Then the file upload area should still be present