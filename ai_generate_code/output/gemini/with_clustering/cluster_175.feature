# Cluster: 175
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 175
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-289_Extend_Text__Cell_Properties_Numbers_Text_Enter_numbers_first.html
Feature: Extend Text Cell Properties - Numbers

  Background:
    Given a new spreadsheet is created

  Scenario: Verify text cell properties with numbers
    Given the user inputs numbers 1, 2, 3 into cells A1, A2, A3
    And the user inputs formula =sum(A1:A3) into cell A4
    When the user selects cell A1
    And the user opens Format Cells dialog and selects Numbers tab
    Then the category should be General by default
    When the user changes category to Text
    And the user clicks OK
    Then the number in A1 should remain a number
    And the formula result in A4 should not update
    When the user enters a number into cell A1 again
    Then the entered number should be formatted as text and left-justified
    And the formula result in A4 should update properly
    When the user selects cell A1
    And the user changes the category back to General via Format Cells dialog
    Then the content in A1 should remain text
    And the formula result in A4 should not update
    When the user enters a number into cell A1 again
    Then the content in A1 should be formatted as a number
    And the formula result in A4 should update properly
    When the user performs undo and redo several times
    Then undo and redo should perform properly
    When the user saves and closes the file
    And the user opens the file
    Then the file should be saved properly

