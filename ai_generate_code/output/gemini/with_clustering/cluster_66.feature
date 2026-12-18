# Cluster: 66
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table Column AutoFit Functionality

  Background:
    Given a new text document is opened

  Scenario: Adjust column width of nested table
    Given a table is created
    And another table is inserted in a cell of the first table
    And some data is input into the inner table
    When I select menu Table-AutoFit-Column Width
    Then the Column width dialog pops up
    And I modify the width and click OK
    Then the width is set correctly

  Scenario Outline: Optimal column width for nested table
    Given a table is created
    And another table is inserted in a cell of the first table
    And some data with varying string lengths is input into the inner table
    When I move the cursor to the inner table
    And I change the column width
    And I select menu Table-AutoFit-Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And <action> is performed successfully

    Examples:
      | action    |
      | Undo      |
      | Redo      |