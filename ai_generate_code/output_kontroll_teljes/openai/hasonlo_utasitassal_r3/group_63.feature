# Csoport: 63
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents Functionality

  Background: 
    Given a new spreadsheet is created
    And contents (including normal text, numbers, date, time, formula, etc.) are input properly
    And cell comments are created properly
    And text and cell properties are changed properly

  Scenario Outline: Delete contents from selected cells
    When some objects (drawing object, graphic, chart, etc.) are inserted into the sheet
    And a range that covers some input data and some of the inserted objects is selected
    And the contents of selected cells are deleted
    And "<delete_option>" is selected and other options are deselected
    Then "<expected_result>"

  Examples:
    | delete_option | expected_result                                                                                                         |
    | Formula       | Only formulas in selected range are deleted, others should be kept. Contents and objects out of selected range should not be impacted. |
    | Normal        | Contents in selected cells should be deleted, cell comments and properties should be kept.                                       |
    
  Scenario: Undo and Redo
    When the delete operation is performed
    Then Undo and redo should perform properly
