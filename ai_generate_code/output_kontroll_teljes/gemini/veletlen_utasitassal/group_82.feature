# Csoport: 82
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: User Variable Input Field and Spreadsheet Delete Contents

Scenario: Verify Field Names are hidden in Input Fields
Given I have started AOO Writer successfully
When I create a new field via Create, Field, Others
Then the reference is inserted in the Frame
And the Field name is not shown in the text area

Scenario Outline: Verify Delete Contents functionality for formulas
Given a new spreadsheet is created
And I have input <contents> into cells
And I have created cell comments for those cells
And I have changed text and cell properties for those cells
And I have inserted objects into the sheet
When I select a range covering input data and objects
And I open the Delete Contents dialog
And I select the Formula option and deselect other options
And I click the OK button
Then only formulas in the selected range are deleted
And other contents and objects are kept
And the operations should support Undo and Redo

Examples:
| contents |
| normal text |
| numbers |
| date |
| time |
| formula |
