# Csoport: 63
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents Functionality

  Background:
    Given a new spreadsheet is created
    And contents including normal text, numbers, date, time, formula, and objects are input properly
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells

  Scenario Outline: Delete contents based on type
    Given a selection of <selected_range>
    When I delete contents of the selected cells
    Then the Delete Contents dialog should open
    And I select <option> and deselect other options
    And click the OK button
    Then only <expected_deletion> in the selected range should be deleted
    And contents and objects out of the selected range should not be impacted
    And I undo then redo actions
    Then undo and redo should perform properly

  Examples:
    | selected_range                | option    | expected_deletion  |
    | a range that covers input data and inserted objects | Formula    | formulas           |
    | all cells containing normal contents                   | Normal     | normal contents     |
