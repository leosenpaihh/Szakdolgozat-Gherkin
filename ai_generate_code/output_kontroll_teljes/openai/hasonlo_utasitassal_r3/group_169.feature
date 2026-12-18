# Csoport: 169
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit Functionality

  Background:
    Given a new text document

  Scenario Outline: Adjust row height using AutoFit
    When I create a table and input some data in cells
    And I change row height by selecting menu Table-)AutoFit-)Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And I perform undo/redo
    Then it is done successfully
    When I change some row heights and then select them
    And I select menu Table-)AutoFit-)Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection
    And I perform manual adjustments
    Then the importance is noted

  Scenario Outline: Adjust column width using AutoFit
    When I create a table and input some data in cells
    And I change column width by selecting menu Table-)AutoFit-)Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And I perform undo/redo
    Then it is done successfully
    When I change some column widths and then select them
    And I select menu Table-)AutoFit-)Distribute Columns Evenly
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection
    And the total width of the table does not exceed the width of the page
    And I perform manual adjustments
    Then the importance is noted
