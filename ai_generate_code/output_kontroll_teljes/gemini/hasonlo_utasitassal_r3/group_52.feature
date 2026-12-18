# Csoport: 52
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Format Cells - Numbers Tab Functionality

Background:
Given a new spreadsheet is created

Scenario Outline: Verify cell formatting for specific number categories
Given I input a value into a cell
And I select the cell
When I open the Format Cells dialog and activate the Numbers tab
Then the default category should be General
And all other controls in the dialog should be grayed out
When I change the category to "<Category>"
Then the category is changed and the preview is updated
And I select a format from the list
When I click OK
Then the "<FormatType>" format should be applied properly
And I can undo and redo the changes successfully
And the file can be saved and reopened successfully

Examples:
| Category | FormatType |
| Date     | Date       |
| Percent  | Percent    |

Scenario: Verify language selection in Numbers tab
Given I input a decimal into a cell
And I select the cell
When I open the Format Cells dialog and activate the Numbers tab
Then the default category should be General
When I change the category
Then the Language list is enabled and a default format is selected
When I select an option from the Language list
Then the language is changed and available formats are updated
When I select an option from the format list
Then the specific format is selected and the preview is updated
And I click OK
Then the specific format should be applied properly
And I can undo and redo the changes successfully
And the file can be saved and reopened successfully

Scenario Outline: Verify multiple cell formatting for <Category>
Given I input a value into two separate cells
And I select both cells
When I open the Format Cells dialog and activate the Numbers tab
Then the category should be General
When I change the category to "<Category>"
And I specify a format and click OK
Then the specific "<Category>" format should be applied to selected cells
And I can undo and redo the changes successfully
And the file can be saved and reopened successfully

Examples:
| Category |
| Date     |
| Percent  |
