# Cluster: 82
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
Feature: Extend Text Cell Properties Alignment Shrink to fit cell size

  Scenario: Verify text cell properties alignment shrink to fit cell size functionality
    Given I have a new spreadsheet
    When I input text that exceeds cell boundaries into a cell
    And I select the cell
    And I open the Format Cells dialog and navigate to the Alignment tab
    Then clicking the Shrink to fit cell size checkbox toggles between Checked and Unchecked states
    When I set Shrink to fit cell size to Checked and click OK
    Then the text in the selected cell displays properly by shrinking to fit
    When I select a range of cells including the previously modified cell
    And I open the Format Cells dialog to the Alignment tab
    Then the Shrink to fit cell size state is Don't care if there are mixed states in the selection
    When I click the Shrink to fit cell size checkbox
    Then the state cycles between Checked, Unchecked, and Don't care
    When I set Shrink to fit cell size as Don't care and click OK
    Then the cells in the range retain their original individual shrink states
    When I set Shrink to fit cell size as Unchecked for the range and click OK
    Then none of the cells in the range are shrunk
    When I set Shrink to fit cell size as Checked for the range and click OK
    Then all cells in the range are shrunk
    When I perform undo and redo actions
    Then undo and redo perform properly
    And I save and close the file
    When I re-open the file
    Then the shrunk states are preserved correctly

# Source: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
Feature: Verify text and cell properties for alignment in Asian layout mode

Background:
Given a new spreadsheet is created
And the option Show UI elements for East Asian writings is enabled in Language Settings

Scenario: Verify Vertically stacked and Asian layout mode behavior in Format Cells
Given I have input contents into a selection of cells
And I enter the Format Cells dialog and activate the Alignment tab
When I click on Vertically stacked
Then the state changes between Checked and Unchecked
And Text degrees and Reference edge are disabled when Vertically stacked is checked
When I check Vertically stacked and click OK
Then texts in selected cells should be vertically stacked
When I re-enter the Alignment tab of the Format Cells dialog
And I click on Asian layout mode
Then the state changes between Checked and Unchecked
When I check Asian layout mode and click OK
Then texts in selected cells should display properly

Scenario: Verify Don't care state for Asian layout mode
Given I have a selection of cells with mixed Asian layout mode states
When I enter the Format Cells dialog and activate the Alignment tab
Then the state of Asian layout mode is Don't care
When I click on Asian layout mode
Then the state changes among Checked, Unchecked, and Don't care
When I set Asian layout mode as Don't care and click OK
Then cells in the selected range should keep their original states respectively

Scenario: Verify persistent application of layout modes
Given I set Vertically stacked as Unchecked and click OK
Then no cell in the selected range is in Asian layout mode
When I set Vertically stacked as Checked and click OK
Then all cells in the selected range are in Asian layout mode
And I perform undo and redo operations
And I save and close the file
And I re-open the file
Then Vertically stacked states should be saved properly

