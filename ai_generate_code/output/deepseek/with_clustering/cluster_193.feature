# Cluster: 193
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 193
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-276_Extend_Text__Cell_Properties_Alignment_Text_degree.html
Feature: Text Cell Properties Alignment Text Degree

  Scenario: Verify that text cell properties alignment text degree can be applied and modified properly
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and go to the Alignment tab page
    And I type some characters into the degrees field
    Then characters are not accepted
    When I type a whole number larger than 359 into the degrees field
    Then the degrees value is 359
    When I type a decimal between 0 and 359 into the degrees field
    Then only the whole number is input
    When I type a whole number between 0 and 359 into the degrees field
    Then the value is input and the knob is updated properly
    When I click the OK button
    Then the specific degrees are applied to the texts
    When I repeat steps for several different values
    Then the results are the same
    When I select a cell range which covers the cell mentioned earlier
    Then the cells are selected
    And the degrees is blank in the Text and Cell Properties dialog if there are more than one degree values in the selected range
    When I set a degrees value and click the OK button
    Then the specific degrees are applied to the selected texts
    When I undo several times and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file and check
    Then the file is saved properly

