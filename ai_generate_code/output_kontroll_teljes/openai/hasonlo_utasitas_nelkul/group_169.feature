# Csoport: 169
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit Functionality in Tables

  Background:
    Given I have a new text document

  Scenario: Adjust row height using AutoFit
    When I create a table and input some data in cells
    And I change row height by selecting the menu Table -> AutoFit -> Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    When I perform undo/redo
    Then it is successful
    When I change some rows height and then select them
    And I select the menu Table -> AutoFit -> Distribute Rows Equally
    Then it adjusts the height of the selected rows to match the height of the tallest row in the selection
    And I note the importance of manual adjustments

  Scenario: Adjust column width using AutoFit
    When I create a table and input some data in cells
    And I change column width by selecting the menu Table -> AutoFit -> Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    When I perform undo/redo
    Then it is successful
    When I change some column width and then select them
    And I select the menu Table -> AutoFit -> Distribute Columns Evenly
    Then it adjusts the width of the selected columns to match the width of the widest column in the selection
    And I note the importance of manual adjustments
