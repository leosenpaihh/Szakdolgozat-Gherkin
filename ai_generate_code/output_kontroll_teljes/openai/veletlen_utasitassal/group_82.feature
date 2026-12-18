# Csoport: 82
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: User Variable Input Field and Delete Contents Functionality

  Background:
    Given the application is open

  Scenario: User variable input field shows no field names
    When the user starts AOO Writer
    Then AOO Writer should start successfully
    When the user creates a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When the user checks the field name in the text area
    Then field names should no longer be shown for input fields

  Scenario: Delete Contents function works properly
    Given a new spreadsheet is created
    When the user inputs contents (including normal text, numbers, date, time, formula, etc.) into some cells
    Then contents should be input properly
    When the user creates cell comments for some of the cells mentioned above
    Then cell comments should be created properly
    When the user changes text and cell properties for some of the cells mentioned above
    Then properties should be changed properly
    When the user inserts some objects (drawing object, graphic, chart, etc.) into the sheet
    Then objects should be inserted
    When the user selects a range that covers some input data and some of the inserted objects
    And the user deletes contents of selected cells
    Then the Delete Contents dialog should open
    When the user selects 'Formula' and deselects other options, then clicks OK button
    Then only formulas in the selected range should be deleted, others should be kept, and contents and objects out of selected range should not be impacted
    When the user undoes the operation
    Then undo should perform properly
    When the user redoes the operation
    Then redo should perform properly
