# Cluster: 45
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
Feature: Text Cell Properties Alignment Reference Edge

Scenario: Verify text cell properties alignment reference edge
  Given a new spreadsheet is created
  When texts are input into a cell and the cell is selected
  And the Format Cells dialog is opened and the Alignment tab page is activated
  And an option of reference edge is selected and OK is clicked
  Then the specific option should be applied
  When the text degrees are changed via sidebar or dialog
  Then the texts should be rotated properly
  When step 5 is repeated several times
  Then the texts should be rotated properly
  When steps 2 to 6 are repeated several times with different reference edge options
  Then the texts should be rotated properly
  When a cell range covering the cell from step 2 is selected
  Then the cells are selected
  And the degrees in Text and Cell Properties dialog are checked
  Then none option is selected if there are more than one reference edge options in the selected range
  When an option of reference edge is selected and OK is clicked
  Then the specific option should be applied
  When undo is performed several times and redo is performed several times
  Then undo and redo should perform properly
  When the file is saved and closed
  And the file is re-opened and checked
  Then the file should be saved properly

# Source: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
Feature: Text and Cell Properties Effects Strikethrough

  Scenario: Verify that text and cell properties can be applied and modified properly for effects strikethrough
    Given a new spreadsheet is created
    When input data into a cell and select the cell
    And enter the Format Cells dialog and activate the Font Effects tab page
    And select an option from the strikethrough list and click OK
    Then the preview in the preview field should update and strikethrough is applied properly
    When repeat steps several times with different strikethroughs
    Then the behavior should be consistent
    When select a cell range which covers the previously mentioned cell
    Then the cells are selected
    When check strikethrough in the Text and Cell Properties dialog
    Then strikethrough is blank if there are more than one strikethroughs in the selected range
    When select a strikethrough and click OK
    Then the preview in the preview field should update and strikethrough is applied to all selected cells
    When undo several times and redo several times
    Then undo and redo should perform properly
    When save and close the file
    And re-open the file and check
    Then the applied strikethrough should be saved properly

# Source: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
Feature: Text and Cell Properties Horizontal Alignment

Scenario: Verify horizontal alignment can be applied and modified properly
Given a new spreadsheet is created
When texts are input into a cell and the cell is selected
And the Text and Cell Properties dialog is opened with the Alignment tab page active
And an option is selected from the Horizontal list and OK is clicked
Then the contents in the cell are horizontally aligned
When steps 3 and 4 are repeated several times with different horizontal options
Then the contents in the cell are horizontally aligned each time
When a cell range covering the cell mentioned in step 2 is selected
Then the cells are selected
And the horizontal alignment is checked in the Text and Cell Properties dialog
Then the horizontal alignment is blank if there is more than one horizontal alignment in the selected range
When an option is selected from the Horizontal list and OK is clicked
Then the contents in all cells in the selected range are horizontally aligned
When undo is performed several times and redo is performed several times
Then undo and redo should perform properly
When the file is saved and closed
And the file is re-opened and checked
Then the applied horizontal alignments should be saved properly

# Source: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
Feature: Verify text and cell properties alignment text direction

Background:
  Given AOO is installed under certain locale
  And Launch AOO
  And Check on 'Enable for complex texts layout(CTL)' in 'Tools-> Options-> Language Settings -> Languages' to show CTL font properties in Text and Cell Properties dialog

Scenario: Apply and modify text direction in text and cell properties
  When New a spreadsheet
  Then New spreadsheet is created
  When Input texts into a cell, then select the cell
  And Enter Text and Cell Properties dialog then active Alignment tab page
  And Select an option from Text direction list, then click OK button
  Then Specific text direction should be applied properly
  When Repeat steps 2 to 4 several times, try different options
  Then Ditto
  When Select a cell range which covers the cell mentioned in step 2
  Then Cells are selected
  When Check Text direction in Text and Cell Properties dialog
  Then Text direction is blank if there are more than one direction options in selected range
  When Select an option from Text direction, then click OK button
  Then Specific text direction should be applied properly to contents in all selected cells
  When Undo several times, then redo several times
  Then Undo and redo should perform properly
  When Save and close file
  And Re-open the file and check
  Then File should be saved properly

