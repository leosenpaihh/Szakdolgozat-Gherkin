# Cluster: 175
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 175
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-289_Extend_Text__Cell_Properties_Numbers_Text_Enter_numbers_first.html
Feature: Text Cell Properties Modification for Numbers

  Background:
    Given a new spreadsheet is created

  Scenario: Verify that text cell properties can be applied/modified properly for numbers
    When I input numbers into a cell range by entering 1, 2, 3 into cell A1, A2, A3 respectively
    And I input a formula into another cell by referring to cells A1, A2, A3 and inputting =sum(A1:A3) into A4
    And I select one cell mentioned in the previous step
    And I enter 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General as default
    When I change the category to Text
    Then the category is changed
    And I click OK button
    Then the number in the selected cell remains a number, it won't be converted to text
    And the formula result should not update
    When I enter a number into the selected cell again and press Enter
    Then the entered number is formatted as text, it should be left-justified, and the formula result should update properly
    When I select the cell again and change the category back to General via 'Format Cells' dialog
    Then the content in the selected cell remains text, it won't be converted to number
    And the formula result should not update
    When I repeat the previous step
    Then the content in the selected cell is formatted as number, and the formula result should update properly
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    Then the file should be saved properly
    When I open the file
    Then the file should be opened correctly

