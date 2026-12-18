# Cluster: 84
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Drag and move data from row/column header bar
  Background:
    Given the application is launched
    And a sc document is created
    And data is input into cells

  Scenario Outline: Drag and move row or column with <dataType> without losing it
    Given <precondition>
    When the user drags and moves a row or column with <dataType> to another position
    Then the selected row or column is moved to the position correctly
    When the user presses Ctrl+Z or clicks Edit-Undo
    Then the move row or column is undone successfully
    When the user presses Ctrl+Y or clicks Edit-Redo
    Then the move row or column is redone successfully
    When the user drags and moves several rows or columns with <dataType> to another position
    Then the selected rows or columns are moved to the position correctly
    When the user presses Ctrl+Z or clicks Edit-Undo
    Then the move rows or columns is undone successfully
    When the user presses Ctrl+Y or clicks Edit-Redo
    Then the move rows or columns is redone successfully

    Examples:
      | dataType    | precondition                                                                 |
      | comments    | comments are created by selecting data and clicking Insert-Comments then inputting notes |
      | format      | format is applied to the data and all format works correctly                  |
      | validity    | validity is created for cells by clicking Data-Validity and all validity works correctly |
      | hyperlink   | hyperlinks are created in the document                                        |
      | formulas    | formulas are created according to the data and all formulas work correctly    |