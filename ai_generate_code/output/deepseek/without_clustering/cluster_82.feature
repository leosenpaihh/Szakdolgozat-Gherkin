# Cluster: 82
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
Feature: Text and Cell Properties Alignment Shrink to Fit Cell Size

Scenario: Verify shrink to fit cell size can be applied and modified properly
Given a new spreadsheet is created
When many texts are input into a cell so that texts cannot display completely in one cell and the cell is selected
And the Format Cells dialog is opened and the Alignment tab page is activated
And Shrink to fit cell size is clicked several times
Then state of Shrink to fit cell size changes between Checked and Unchecked
When Shrink to fit cell size is checked and OK button is clicked
Then texts in selected cell display properly
When a cell range covering the cell mentioned above is selected
Then cells are selected
When Shrink to fit cell size is checked in Text and Cell Properties dialog
Then state of Shrink to fit cell size is Don't care if there are more than one states in selected cells
When Shrink to fit cell size is clicked several times
Then state of Shrink to fit cell size changes among Checked, Unchecked and Don't care
When Shrink to fit cell size is set as Don't care and OK button is clicked
Then cells in selected range should keep original state respectively
When the selection and dialog steps are repeated and Shrink to fit cell size is set as Unchecked and OK button is clicked
Then none cell in selected range is shrank
When the selection and dialog steps are repeated and Shrink to fit cell size is set as Checked and OK button is clicked
Then all cells in selected range are shrank
When undo is performed several times and redo is performed several times
Then undo and redo should perform properly
When file is saved and closed
And file is re-opened and checked
Then shrank states should be saved properly

# Source: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
Feature: Text and Cell Properties Alignment Asian Layout Mode

  Scenario: Verify Asian layout mode and vertically stacked properties are applied and modified properly
    Given a new spreadsheet is created
    And "Show UI elements for East Asian writings" is checked in Tools - Options - Language Settings - Languages
    And some contents are entered into some cells and those cells are selected
    When the "Format Cells" dialog is opened and the Alignment tab page is activated
    And Vertically stacked is clicked several times
    Then the state of Vertically stacked changes between "Checked" and "Unchecked"
    And Text degrees and Reference edge are disabled when Vertically stacked is checked
    When Vertically stacked is checked and OK is clicked
    Then texts in selected cells are vertically stacked
    When the selected cells are opened in Text and Cell Properties dialog and the Alignment tab page is activated
    And Asian layout mode is clicked several times
    Then the state of Asian layout mode changes between "Checked" and "Unchecked"
    When Asian layout mode is checked and OK is clicked
    Then texts in selected cells display properly
    When all cells mentioned in step 2 are selected
    Then Asian layout mode in "Format Cells" dialog is "Don't care" if there are multiple states in selected cells
    When Asian layout mode is clicked several times
    Then the state of Asian layout mode changes among "Checked", "Unchecked" and "Don't care"
    When Asian layout mode is set as "Don't care" and OK is clicked
    Then cells in the selected range keep their original state respectively
    When Vertically stacked is set as "Unchecked" and OK is clicked
    Then none of the cells in the selected range is in Asian layout mode
    When Vertically stacked is set as "Checked" and OK is clicked
    Then all cells in the selected range are in Asian layout mode
    When Undo is performed several times and Redo is performed several times
    Then Undo and Redo perform properly
    When the file is saved and closed
    And the file is reopened and checked
    Then Vertically stacked states are saved properly

