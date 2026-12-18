# Csoport: 82
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: AOO Input Field and Delete Contents Functionality

  Background:
    Given Open AOO

  Scenario: Field Names are no longer shown for Input Fields
    When I start AOO Writer
    Then I start successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference was inserted in Frame successfully
    When I check Field name in text area
    Then Field Names are no longer shown for Input Field

  Scenario: Verify Delete Contents works properly - delete formula
    When I create a new spreadsheet
    Then a new spreadsheet is created
    When I input contents (including normal text, numbers, date, time, formula, etc.) into some cells
    Then contents should be input properly
    When I create cell comments for some of the cells mentioned above
    Then cell comments should be created properly
    When I change text and cell properties for some of the cells mentioned above
    Then properties should be changed properly
    When I insert some objects (drawing object, graphic, chart, etc.) into the sheet
    Then objects should be inserted
    When I select a range that covers some input data and some of inserted objects
    When I delete contents of selected cells
    Then delete Contents dialog opens
    When I select 'Formula' and deselect other options, then click OK button
    Then only formulas in selected range are deleted, others should be kept. Contents and objects out of selected range should not be impacted
    When I undo then redo
    Then undo and redo should perform properly
