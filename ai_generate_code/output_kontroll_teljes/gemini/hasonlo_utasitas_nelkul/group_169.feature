# Csoport: 169
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit table dimensions

  Scenario: Optimal Row Height
    Given a new text document is created
    And a table is created with data of varying string lengths
    When I change the row height
    And I select Table menu, AutoFit, Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And Undo and Redo actions work successfully
    When I change some rows height and select them
    And I select Table menu, AutoFit, Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario: Optimal Column Width
    Given a new text document is created
    And a table is created with data of varying string lengths
    When I change the column width
    And I select Table menu, AutoFit, Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And Undo and Redo actions work successfully
    When I change some column width and select them
    And I select Table menu, AutoFit, Distribute Columns Evenly
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection
    And the total width of the table does not exceed the width of the page
