# Cluster: 52
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Extend Cell Properties for Numbers

Background:
Given a new spreadsheet is created

Scenario Outline: Verify cell formatting for specific number categories
When I input a value into a cell and select it
And I enter the Format Cells dialog and activate the Numbers tab
Then the category is General by default
And all other controls in the dialog are grayed out
When I change the category to <category>
And I select a format from the list
And I click the OK button
Then the <category> format is applied properly
And I save and close the file
And I open the file
Then the file is saved properly

Examples:
| category |
| Date     |
| Percent  |

Scenario: Verify Language selection in Numbers tab
Given I input a decimal into a cell and select it
When I enter the Format Cells dialog and activate the Numbers tab
Then the category is General by default
When I change the category
And I select a language from the list
And I select a format from the format list
And I click the OK button
Then the specific format is applied properly
And I perform undo and redo several times
And I save and close the file
And I open the file
Then the file is saved properly

Scenario Outline: Verify multiple cell formatting with different categories
Given I input a value into two separate cells
When I select both cells
And I enter the Format Cells dialog and activate the Numbers tab
Then the category is General
When I change the category to <category>
And I specify a format and click the OK button
Then the specific <category> format is applied to both cells
And I perform undo and redo several times
And I save and close the file
And I open the file
Then the file is saved properly

Examples:
| category |
| Date     |
| Percent  |