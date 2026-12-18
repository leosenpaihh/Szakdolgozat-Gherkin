# Csoport: 63
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents Functionality

  Background:
    Given New a spreadsheet

  Scenario: Delete formulas in selected range
    When Input contents (including normal text, numbers, date, time, formula, etc.) into some cells
    And Create cell comments for some of the cells mentioned above
    And Change text and cell properties for some of the cells mentioned above
    And Insert some objects (drawing object, graphic, chart, etc.) into the sheet
    And Select a range that covers some input data and some of inserted objects
    And Delete contents of selected cells
    And Select 'Formula' and deselect other options, then click OK button
    Then Only formulas in selected range are deleted, others should be kept
    And Contents and objects out of selected range should not be impacted
    And Undo then redo
    Then Undo and redo should perform properly

  Scenario: Delete normal contents only
    When Input contents (including normal texts, numbers, date, time, Boolean value, fraction, etc.) into some cells
    And Create cell comments for some of the cells mentioned above
    And Change text and cell properties for some of the cells mentioned above
    And Select all cells mentioned in step 2
    And Delete contents of selected cells
    Then Contents in selected cells should be deleted, cell comments and properties should be kept
    And Undo, then redo
    Then Undo and redo should perform properly
