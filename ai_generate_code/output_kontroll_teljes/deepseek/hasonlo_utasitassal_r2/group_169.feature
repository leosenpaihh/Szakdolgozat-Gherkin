# Csoport: 169
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: Table AutoFit operations

  Background:
    Given a new text document is created

  Scenario: Optimal row height adjustment
    Given a table is created with data in cells having different string lengths
    When the row height is changed
    And the user selects menu Table > AutoFit > Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And undo and redo operations succeed

  Scenario: Distribute rows equally
    Given a table is created with data in cells having different string lengths
    When some rows heights are changed and those rows are selected
    And the user selects menu Table > AutoFit > Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario: Optimal column width adjustment
    Given a table is created with data in cells having different string lengths
    When the column width is changed
    And the user selects menu Table > AutoFit > Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And undo and redo operations succeed

  Scenario: Distribute columns evenly
    Given a table is created with data in cells having different string lengths
    When some column widths are changed and those columns are selected
    And the user selects menu Table > AutoFit > Distribute Columns Evenly
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection
    And the total width of the table does not exceed the width of the page
