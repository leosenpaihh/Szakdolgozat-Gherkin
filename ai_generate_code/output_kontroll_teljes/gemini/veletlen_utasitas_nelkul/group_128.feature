# Csoport: 128
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Text cell properties effects for individual words

Scenario: Verify individual words effect in cell properties
Given a new spreadsheet is created
When I input words into a cell and select the cell
And I enter the Format Cells dialog and activate the Effects tab
Then the Individual words check box is enabled when any of Overlining, Strikethrough, or Underlining is not blank or (Without)
When I select an option from overlining, strikethrough, or underlining list
And I check Individual words and click the OK button
Then the preview field updates
And Overline, Strikethrough, or Underline is properly applied with individual words on
When I repeat these steps with different options
Then the changes are applied properly
When I select a cell range covering the cell
And I check the Text and Cell Properties dialog
Then the Individual words check box state is correct
When I apply properties to the selected range with Individual words enabled
Then the properties are applied to all selected cells
When I perform undo and redo multiple times
Then the actions are performed properly
When I save and close the file
And I re-open the file
Then the applied properties with individual words are saved properly

Feature: MS Word DropDownFormField support

Scenario: Verify OOXML DropDownFormField compatibility
Given a sample document FFCMS2007FFCSW_Comments_Macro.docx
When I open the document in AOO Writer
Then it is opened successfully
And the comments for macro display and act the same as in MS Word 2007
