# Cluster: 45
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
Feature: Text Cell Properties Alignment Modification

  Background:
    Given a new spreadsheet is created

  Scenario: Verify text cell properties can be applied/modified properly for alignment with reference edge
    When input texts into a cell, then select the cell
    And enter 'Format Cells' dialog then activate Alignment tab page
    And select an option of reference edge, then click OK button
    Then specific option should be applied
    When change text degrees via sidebar or dialog
    Then texts should be rotated properly
    And repeat the previous step several times
    And repeat steps 2 to 6 several times, trying different reference edge options
    When select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    When check degrees in Text and Cell Properties dialog
    Then no option is selected if there are more than one reference edge options in selected range
    When select an option of reference edge, then click OK button
    Then specific option should be applied
    When undo several times, then redo several times
    Then undo and redo should perform properly
    When save and close the file
    When re-open the file and check
    Then file should be saved properly

# Source: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
Feature: Verify Text Cell Properties for Strikethrough Effects

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify strikethrough effects in cell properties
    When I input data into a cell, then select the cell
    And I enter the 'Format Cells' dialog and activate the Font Effects tab page
    And I select an option from the strikethrough list, then click OK button
    Then the preview in the preview field should update
    And after clicking the OK button, strikethrough should be applied properly

    When I repeat the previous steps several times, trying different strikethroughs
    Then the results should be consistent

    When I select a cell range that covers the cell mentioned previously
    Then the cells are selected

    When I check strikethrough in the Text and Cell Properties dialog
    Then strikethrough should be blank if there are more than one strikethroughs in the selected range

    When I select a strikethrough, then click the OK button
    Then the preview in the preview field should update
    And after clicking the OK button, strikethrough should be applied to all selected cells

    When I undo several times, then redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file and check
    Then the applied strikethrough should be saved properly

# Source: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
Feature: Text Cell Properties Alignment - Horizontal Alignment

  Background:
    Given a new spreadsheet is created

  Scenario: Verify horizontal alignment of cell properties
    When I input texts into a cell
    And I select the cell
    And I enter the Text and Cell Properties dialog
    And I activate the Alignment tab page
    And I select an option from the Horizontal list
    And I click the OK button
    Then the contents in the cell are horizontally aligned
    
    When I repeat the steps of selecting horizontal options
    Then the contents in the cells are horizontally aligned
    
    When I select a cell range which covers the cell
    Then the cells are selected
    
    When I check horizontal alignment in the Text and Cell Properties dialog
    Then the horizontal alignment is blank if there are more than one horizontal alignments in the selected range
    
    When I select an option from the Horizontal list again
    And I click the OK button
    Then the contents in all cells in the selected range are horizontally aligned
    
    When I undo several times
    And I redo several times
    Then the undo and redo should perform properly
    
    When I save and close the file
    And I re-open the file
    Then the applied horizontal alignments should be saved properly

# Source: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html
Feature: Text Cell Properties Alignment Text Direction

  Background:
    Given AOO is installed under certain locale
    When I launch AOO
    And I check 'Enable for complex texts layout (CTL)' in 'Tools - Options - Language Settings - Languages'

  Scenario: Verify text cell properties can be applied/modified properly - alignment - text direction
    Given I create a new spreadsheet
    Then a new spreadsheet is created
    And I input texts into a cell
    And I select the cell
    When I enter the Text and Cell Properties dialog
    And I activate the Alignment tab page
    And I select an option from the Text direction list
    And I click the OK button
    Then the specific text direction should be applied properly
    And I repeat steps 2 to 4 several times, trying different options
    And I select a cell range which covers the cell mentioned in step 2
    Then the cells are selected
    When I check Text direction in the Text and Cell Properties dialog
    Then the text direction is blank if there are more than one direction options in the selected range
    When I select an option from Text direction
    And I click the OK button
    Then the specific text direction should be applied properly to contents in all selected cells
    When I undo several times
    And I redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

