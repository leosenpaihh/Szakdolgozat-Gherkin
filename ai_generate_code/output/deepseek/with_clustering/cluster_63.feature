# Cluster: 63
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Delete Contents functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Delete formula contents from selected cells
    Given contents including normal text, numbers, date, time, and formula are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    And some objects including drawing object, graphic, and chart are inserted into the sheet
    When a range that covers some input data and some inserted objects is selected
    And contents of selected cells are deleted
    Then the Delete Contents dialog opens
    When "<option>" is selected and other options are deselected, then OK button is clicked
    Then only formulas in the selected range are deleted and others are kept
    And contents and objects out of the selected range are not impacted
    When undo is performed then redo is performed
    Then undo and redo should perform properly

    Examples:
      | option  |
      | Formula |

  Scenario Outline: Delete normal contents directly from selected cells
    Given contents including normal texts, numbers, date, time, Boolean value, and fraction are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    When all cells mentioned above are selected
    And contents of selected cells are deleted
    Then contents in selected cells should be deleted and cell comments and properties should be kept
    When undo is performed then redo is performed
    Then undo and redo should perform properly

    Examples:
      | option |
      | normal |