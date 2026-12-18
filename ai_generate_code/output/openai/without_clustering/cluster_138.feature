# Cluster: 138
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
Feature: Extend Text Cell Properties for Negative Numbers

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify text cell properties for negative numbers in red
    When I input numbers (including positive, negative, whole number, decimal, etc.) into some cells
    And I select the cells
    And I enter the 'Format Cells' dialog and active the Numbers tab
    Then the category should be General by default
    And the Negative numbers red check box should be disabled
    When I change the category several times
    Then the Negative numbers red check box should be enabled only when the category is Number, Percent, or Currency
    When I change the category to Number, Percent, or Currency
    Then the category is changed
    And the default format in the format list is selected
    And the Negative numbers red check box is enabled
    When I check the Negative numbers red check box
    Then the check box is checked
    And the preview in the preview field should update properly
    When I click the OK button
    Then the specified number format should be applied properly
    And negative numbers should display in red
    When I select some of the cells and uncheck the Negative numbers red check box in the dialog
    Then the selected negative numbers should display in default color
    When I repeat steps 2 to 8 several times, trying different categories (Number/Percent/Currency)
    Then the behavior should be the same
    When I undo several times
    And I redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
Feature: Text Cell Properties Numbers Thousands Separator

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify that text cell properties can be applied/modified properly for numbers with thousands separator
    When input numbers into some cells, then select the cells
    Then enter 'Format Cells' dialog, and activate Numbers tab
    And verify category should be General by default, and thousands separator check box should be disabled
    When change category to <Category>
    Then thousands separator check box should be enabled
    When check on thousands separator check box
    Then check box should be checked, preview in preview field should update properly
    When click OK button
    Then specified number format should be applied properly, proper separator is inserted between thousands
    When select some of the cells, and check off thousands separator check box in dialog
    Then separators should not be removed
    When repeat steps 2 to 8 several times, try different categories (Number/Percent/Currency)
    Then ditto
    When undo several times, then redo several times
    Then undo and redo should perform properly
    When save and close file
    Then file should be saved properly
    When open the file
    Then file should be saved properly

  Examples:
    | Category    |
    | Number      |
    | Percent     |
    | Currency    |

