# Csoport: 169
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit Functionality in Tables

  Background:
    Given I have a new text document
  
  Scenario Outline: Adjust row height using AutoFit
    When I create a table and input data in cells with varying string lengths
    And I change row height using menu Table->AutoFit->Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And I perform an undo/redo operation
    Then the operation is successful
    And I change the height of some rows and select them
    When I select menu Table->AutoFit->Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection
    And I perform a manual operation with importance

  Examples:
    |   |
    |   |

  Scenario Outline: Adjust column width using AutoFit
    When I create a table and input data in cells with varying string lengths
    And I change column width using menu Table->AutoFit->Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And I perform an undo/redo operation
    Then the operation is successful
    And I change the width of some columns and select them
    When I select menu Table->AutoFit->Distribute Columns Evenly
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection
    And the total width of the table does not exceed the width of the page
    And I perform a manual operation with importance

  Examples:
    |   |
    |   |
