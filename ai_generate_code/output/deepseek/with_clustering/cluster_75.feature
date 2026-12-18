# Cluster: 75
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Fill Direction

  Scenario Outline: Verify automatic fill works properly in <direction> direction
    Given a new spreadsheet is created
    When some cells in <singleSelection> are selected and "Edit - Fill" is chosen
    Then the "<direction>" menu item should be disabled
    When data and texts are input into some cells in <singleSelection> or <multipleSelection>
    And a range covering these cells is selected
    And "Edit - Fill - <direction>" is chosen
    Then the selected range is properly filled with contents of the <sourceCells> copied into the <targetCells> and original contents overwritten
    When the previous steps are repeated several times with different contents and cell ranges
    Then the fill behavior should remain consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is re-opened
    Then the filled contents should be saved properly

    Examples:
      | direction | singleSelection | multipleSelection | sourceCells       | targetCells     |
      | Left      | one column      | several columns   | far right cells   | cells to left   |
      | Up        | one row         | several rows      | bottom most cells | selected above  |