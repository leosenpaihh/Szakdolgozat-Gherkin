# Csoport: 82
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: AOO Test Cases

  Scenario: AOOTest-2044 User Variable Input Field - No Field Names for Input Fields
    Given AOO is started
    And AOO Writer is started successfully
    When a new field is created by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the field name is checked in the text area
    Then Field Names are no longer shown for Input Field

  Scenario Outline: AOOTest-714 Extend Cell Delete Contents Selection Formula
    Given a new spreadsheet is created
    And contents including <content_type> are input into some cells
    And cell comments are created for some of the cells
    And text and cell properties are changed for some of the cells
    And objects are inserted into the sheet
    When a range covering some input data and some inserted objects is selected
    And contents of selected cells are deleted
    Then the Delete Contents dialog opens
    When "Formula" is selected and other options are deselected, then OK is clicked
    Then only formulas in the selected range are deleted and others are kept
    And contents and objects out of the selected range are not impacted
    When undo then redo is performed
    Then undo and redo perform properly

    Examples:
      | content_type |
      | normal text |
      | numbers |
      | date |
      | time |
      | formula |
      | drawing object |
      | graphic |
      | chart |
