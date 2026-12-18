# Cluster: 127
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Edit input fields in read-only mode

  Background:
    Given I have started AOO Writer successfully

  Scenario Outline: In-place editing of Input Fields in read-only mode
    Given I create a new "<field_type>" field
    And I save the document as an odt file and set the property to read-only
    When I open the document in read-only mode
    And I edit the input field
    Then the input field should be editable
    And the field shadings for the input field should be visible

    Examples:
      | field_type           |
      | Input field          |
      | User Variable field  |