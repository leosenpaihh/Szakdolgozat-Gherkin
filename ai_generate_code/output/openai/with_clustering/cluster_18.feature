# Cluster: 18
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 18
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-277_Extend_Text__Cell_Properties_Borders_Spacing_to_content_Not_synchronize.html
Feature: Extend Text Cell Properties Borders Spacing to Content Not Synchronize

  Background: 
    Given a new spreadsheet

  Scenario: Verify text cell properties can be applied/modified properly
    When I input texts into a cell, then select the cell
    And I enter 'Format Cells' dialog then activate Borders tab page
    Then the values of spacing to content are '1 pt', and Synchronize is checked by default
    But customized values should display
    When I check off the Synchronize check box, then change the value of spacing to content
    Then only the value of specific border is changed
    And the value of other borders should not be impacted
    When I click the OK button
    Then customized values should be applied properly
    When I repeat the steps 3 to 5 several times, trying different values
    Then the same result should occur
    When I select a cell range which covers the cell mentioned
    Then the cells are selected
    When I check the values of spacing to content in Text and Cell Properties dialog
    Then the value of spacing to content of certain border should be blank if there are more than one value of this border in the selected range
    And the Synchronize check box is unchecked if there is any cell in selected range that is asynchronous
    When I set values of spacing to content, then click the OK button
    Then values are applied on all selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file 
    Then the applied values should be saved properly

