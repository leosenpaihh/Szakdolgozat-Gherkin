# Cluster: 72
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Number Format in Table Cells

  Scenario: Apply Number format with custom options
    Given a new text document is open
    And a table is created with numbers in its cells
    When I click "Table - Number Format..."
    Then the Number Format dialog appears
    When I change Category to "Number"
    And I set "Decimal places" to 5 and "Leading zeroes" to 4 in the Options section
    And I check "Negative numbers red" and "Thousands separator"
    And I click OK
    Then the Number Format dialog closes
    And the numbers in the cells are displayed with the configured number format
    When I copy the formatted cell number and paste it into another table cell
    Then the paste succeeds and the number format is preserved
    When I perform Undo and then Redo
    Then the Undo and Redo operations complete successfully

  Scenario: Apply Currency format
    Given a new text document is open
    And a table is created with numbers in its cells
    When I click "Table - Number Format..."
    Then the Number Format dialog appears
    When I change Category to "Currency"
    And I select a format
    And I click OK
    Then the Number Format dialog closes
    And the numbers in the cells are displayed with the selected currency format
    When I copy the formatted cell number and paste it into another table cell
    Then the paste succeeds and the number format is preserved
    When I perform Undo and then Redo
    Then the Undo and Redo operations complete successfully