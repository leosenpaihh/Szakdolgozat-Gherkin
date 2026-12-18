# Csoport: 63
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents in Spreadsheet

  Scenario Outline: Delete formulas only from selected range using Delete Contents dialog
    Given a new spreadsheet is created
    And contents including normal text, numbers, date, time, and formula are input into cells
    And cell comments are created for some cells
    And text and cell properties are changed for some cells
    And objects such as drawing objects, graphics, and charts are inserted into the sheet
    When a range covering some input data and some inserted objects is selected
    And the Delete Contents dialog is opened for the selected cells
    Then the Delete Contents dialog opens
    When "<option>" is selected and other options are deselected, and OK is clicked
    Then only formulas in the selected range are deleted, while others are kept
    And contents and objects outside the selected range are not impacted
    When undo then redo is performed
    Then undo and redo perform properly

    Examples:
      | option  |
      | Formula |

  Scenario: Delete normal contents directly while keeping comments and properties
    Given a new spreadsheet is created
    And contents including normal texts, numbers, date, time, Boolean value, and fraction are input into cells
    And cell comments are created for some cells
    And text and cell properties are changed for some cells
    When all cells mentioned are selected
    And contents of selected cells are deleted
    Then contents in selected cells are deleted
    And cell comments and properties are kept
    When undo then redo is performed
    Then undo and redo perform properly
