# Cluster: 175
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 175
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-289_Extend_Text__Cell_Properties_Numbers_Text_Enter_numbers_first.html
Feature: Extend Text Cell Properties Numbers Text Enter numbers first

  Scenario: Verify that text cell properties can be applied and modified properly for numbers and text
    Given a new spreadsheet is created
    When numbers are entered into a cell range, entering 1, 2, 3 into cells A1, A2, A3 respectively
    And a formula is entered into another cell referring to those cells, entering =sum(A1:A3) into cell A4
    And one cell from the range is selected
    And the Format Cells dialog is opened and the Numbers tab is activated
    Then the Category should be General as default
    When the category is changed to Text
    Then the Category is changed
    When the OK button is clicked
    Then the number in the selected cell remains a number and is not converted to text
    And the formula result should not update
    When a number is entered into the selected cell again and Enter is pressed
    Then the entered number is formatted as text and is left-justified
    And the formula result should update properly
    When the cell is selected again and the category is changed back to General via the Format Cells dialog
    Then the content in the selected cell remains text and is not converted to number
    And the formula result should not update
    When the previous step is repeated
    Then the content in the selected cell is formatted as number
    And the formula result should update properly
    When undo is performed several times and then redo is performed several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is opened again
    Then the file should be saved properly

