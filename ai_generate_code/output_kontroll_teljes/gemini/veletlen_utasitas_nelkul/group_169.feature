# Csoport: 169
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Text and Cell Properties Alignment - Shrink to fit cell size

Scenario: Verify Shrink to fit cell size functionality
Given a new spreadsheet is created
And I input long text into a cell such that it does not display completely
When I select the cell
And I enter the Format Cells dialog and activate the Alignment tab
Then the state of Shrink to fit cell size should change between Checked and Unchecked when clicked
When I check Shrink to fit cell size and click OK
Then the texts in the selected cell should display properly

Scenario: Verify Shrink to fit cell size with multiple cells
Given a spreadsheet exists with multiple cells
When I select a range of cells
And I check Shrink to fit cell size in the Text and Cell Properties dialog
Then the state of Shrink to fit cell size should be Don't care if there are mixed states
When I click Shrink to fit cell size multiple times
Then the state should cycle among Checked, Unchecked, and Don't care
And setting the state to Don't care keeps the original state of cells
And setting the state to Unchecked ensures no cell is shrunk
And setting the state to Checked ensures all cells in the range are shrunk
And Undo and Redo operations perform properly
And the file is saved and re-opened
Then the shrink states should be preserved

Feature: Data Validity Functionality

Scenario: Combine manual input and mouse selection in Validity dialog
Given the application is launched
And a new SC document is created
When I click Data then Validity
Then the Validity dialog should pop up
When I switch to the Criteria tab and select Cell range from Allow
And I click the Shrink button
Then the Shrink window should pop up
When I input a legal value into the shrink window
And I click the Shrink button
Then the Shrink window should close and return to the Validity dialog
When I click OK in the Validity dialog
Then the settings should be applied successfully
