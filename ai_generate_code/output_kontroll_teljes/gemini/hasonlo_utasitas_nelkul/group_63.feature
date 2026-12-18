# Csoport: 63
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Extend Cell Delete Contents

  Background:
    Given a new spreadsheet is created

  Scenario: Verify Delete Contents works for formulas
    Given contents including normal text, numbers, date, time, and formulas are input into some cells
    And cell comments are created for some cells
    And text and cell properties are changed for some cells
    And objects including drawing, graphic, or chart are inserted into the sheet
    When I select a range that covers input data and inserted objects
    And I open the Delete Contents dialog
    And I select 'Formula' and deselect other options
    And I click the OK button
    Then only formulas in the selected range are deleted
    And other contents and objects in the selected range are kept
    And contents and objects out of the selected range are not impacted
    And undo and redo should perform properly

  Scenario: Verify Delete Contents works for normal contents only
    Given contents including normal texts, numbers, date, time, Boolean value, and fraction are input into some cells
    And cell comments are created for some cells
    And text and cell properties are changed for some cells
    When I select all cells with input contents
    And I delete the contents of the selected cells
    Then contents in selected cells should be deleted
    And cell comments and properties should be kept
    And undo and redo should perform properly
