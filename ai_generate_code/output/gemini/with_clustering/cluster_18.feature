# Cluster: 18
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 18
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-277_Extend_Text__Cell_Properties_Borders_Spacing_to_content_Not_synchronize.html
Feature: Extend Text Cell Properties Borders Spacing to content Not synchronize

  Scenario: Verify text cell properties can be applied or modified for borders spacing to content without synchronization
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Borders tab page
    Then the values of spacing to content should be 1 pt and Synchronize should be checked by default
    When I uncheck the Synchronize check box
    And I change the value of spacing to content for a specific border
    Then only the value of the specific border is changed and other borders remain unchanged
    When I click the OK button
    Then the customized values should be applied properly
    When I repeat the process of changing spacing values several times
    Then the changes should be applied properly each time
    When I select a cell range covering the previous cell
    And I check values of spacing to content in the Text and Cell Properties dialog
    Then the value of spacing to content for a border should be blank if there are multiple values
    And the Synchronize check box should be unchecked if any cell in the range is asynchronous
    When I set new values of spacing to content and click the OK button
    Then the values should be applied to all selected cells
    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the applied values should be saved properly

