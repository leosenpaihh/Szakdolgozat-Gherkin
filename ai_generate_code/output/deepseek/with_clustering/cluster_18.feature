# Cluster: 18
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 18
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-277_Extend_Text__Cell_Properties_Borders_Spacing_to_content_Not_synchronize.html
Feature: Modify text cell properties borders spacing to content without synchronization

  Scenario: Verify text cell properties borders spacing to content modifications
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Borders tab page
    Then the values of spacing to content are 1 pt and Synchronize is checked by default, otherwise customized values should display
    When I uncheck the Synchronize check box and change the value of spacing to content
    Then only the value of the specific border is changed and values of other borders are not impacted
    When I click the OK button
    Then customized values are applied properly
    When I repeat the previous steps several times with different values
    Then the same behavior is observed
    When I select a cell range that covers the previously modified cell
    Then the cells are selected
    And the value of spacing to content of a certain border is blank if there are more than one value of this border in the selected range
    And the Synchronize check box is unchecked if any cell in the selected range is asynchronous
    When I set values of spacing to content and click the OK button
    Then values are applied on all selected cells
    When I undo several times and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file and check
    Then applied values are saved properly

