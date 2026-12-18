# Csoport: 63
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents

  Scenario: Delete formula contents in a selected range
    Given a new spreadsheet is created
    When contents including normal text, numbers, date, time, and formula are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    And objects such as drawing object, graphic, and chart are inserted into the sheet
    And a range that covers some input data and some inserted objects is selected
    And contents of selected cells are deleted
    Then the Delete Contents dialog opens
    When Formula is selected and other options are deselected, and OK is clicked
    Then only formulas in the selected range are deleted and others are kept
    And contents and objects out of the selected range are not impacted
    When undo then redo is performed
    Then undo and redo perform properly

  Scenario: Delete normal contents directly
    Given a new spreadsheet is created
    When contents including normal texts, numbers, date, time, Boolean value, and fraction are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    And all cells mentioned are selected
    When contents of selected cells are deleted
    Then contents in selected cells are deleted
    And cell comments and properties are kept
    When undo then redo is performed
    Then undo and redo perform properly
