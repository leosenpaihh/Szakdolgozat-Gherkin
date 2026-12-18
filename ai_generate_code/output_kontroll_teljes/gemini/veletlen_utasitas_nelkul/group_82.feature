# Csoport: 82
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html

Feature: User Variable Input Field and Delete Contents functionality

Scenario: Verify that Field Names are no longer shown for Input Fields
  Given I start AOO Writer
  When I create a new field by selecting "Create->Field->Others..."
  Then the reference is inserted in the Frame successfully
  And the Field name is not shown in the text area

Scenario: Verify that Delete Contents works properly for formulas
  Given I have a new spreadsheet
  When I input normal text, numbers, dates, times, and formulas into cells
  And I create cell comments for some of the cells
  And I change text and cell properties for some of the cells
  And I insert objects including drawing objects, graphics, and charts into the sheet
  And I select a range covering input data and inserted objects
  And I trigger the Delete Contents action
  Then the Delete Contents dialog opens
  When I select 'Formula' and deselect other options
  And I click the OK button
  Then only formulas in the selected range are deleted
  And other contents and objects in the selected range are kept
  And contents and objects outside the selected range are not impacted
  And the undo and redo actions perform properly
