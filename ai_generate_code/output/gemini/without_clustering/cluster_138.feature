# Cluster: 138
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
Feature: Verify Negative numbers red cell property

Background:
Given a new spreadsheet is created

Scenario Outline: Verify Negative numbers red property behavior for different categories
Given I input numbers into cells and select them
When I open the Format Cells dialog and activate the Numbers tab
Then the Category should be General by default and Negative numbers red check box should be disabled
When I change the category to <category>
Then the Negative numbers red check box should be <state>
When I check on Negative numbers red check box
Then the check box is checked and the preview should update properly
When I click OK button
Then the specified number format should be applied and negative numbers should display in red
When I select the cells and uncheck the Negative numbers red check box
Then the selected negative numbers should display in the default color

Examples:
| category | state |
| Number | enabled |
| Percent | enabled |
| Currency | enabled |
| General | disabled |

Scenario: Verify default state for Currency category
Given I input numbers into cells and select them
When I open the Format Cells dialog and activate the Numbers tab
And I change the category to Currency
Then the Negative numbers red check box should be checked by default

Scenario: Verify undo and redo functionality
Given I have applied and modified Negative numbers red properties in cells
When I perform undo several times
Then the spreadsheet should revert to previous states
When I perform redo several times
Then the spreadsheet should reapply the changes properly

Scenario: Verify file persistence
Given I have applied Negative numbers red property to cells
When I save and close the file
And I open the file
Then the file should be saved properly with the applied formatting

# Source: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html
Feature: Extend Text Cell Properties Numbers Thousands separator

  Scenario: Verify thousands separator functionality in cell properties
    Given a new spreadsheet is created
    When the user inputs numbers into some cells and selects them
    And the user opens the Format Cells dialog and activates the Numbers tab
    Then the category should be General by default
    And the Thousands separator check box should be disabled
    When the user changes the category several times
    Then the Thousands separator check box should be enabled only when the category is Number, Percent, or Currency
    When the user changes the category to Number, Percent, or Currency
    Then the category is changed and the default format is selected
    And the Thousands separator check box state should depend on the default format
    When the user checks the Thousands separator check box
    Then the check box is checked
    And the preview field updates properly
    When the user clicks the OK button
    Then the specified number format is applied with a proper thousands separator
    When the user selects the cells and unchecks the Thousands separator check box
    Then the separators should be removed
    When the user repeats the process for Number, Percent, and Currency categories
    Then the formatting should be applied and removed consistently
    When the user performs undo and redo operations
    Then the undo and redo actions should perform properly
    When the user saves, closes, and reopens the file
    Then the file should be saved and loaded properly

