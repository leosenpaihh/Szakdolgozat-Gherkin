# Csoport: 52
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Extend cell properties for numbers

Background:
Given a new spreadsheet is created

Scenario Outline: Verify cell properties for <category>
Given a value is input into a cell
And the cell is selected
When the Format Cells dialog is opened to the Numbers tab
Then the default category should be General
And all other controls should be grayed out
When the category is changed to "<category>"
Then the default format for "<category>" is selected
And the preview field updates properly
When the OK button is clicked
Then the "<category>" format is applied properly
When the file is saved and closed
And the file is reopened
Then the file should be saved properly

Examples:
| category |
| Date     |
| Percent  |

Scenario: Verify language settings in cell properties
Given a decimal is input into a cell
And the cell is selected
When the Format Cells dialog is opened to the Numbers tab
Then the default category should be General
When the category is changed
Then the language list is enabled
And the default format is selected
When an option is selected from the language list
Then the language is changed
And available formats in the format list are updated
When an option is selected from the format list
Then the specific format is selected
And the preview field updates properly
When the OK button is clicked
Then the specific format is applied properly
When the file is saved and closed
And the file is reopened
Then the file should be saved properly

Scenario Outline: Verify multiple cell selection and undo/redo for <category>
Given values are input into two different cells
And the two cells are selected
When the Format Cells dialog is opened to the Numbers tab
Then the category should be General
When the category is changed to "<category>"
And a specific format is specified
And the OK button is clicked
Then the specific "<category>" format is applied to the selected cells
When undo is performed several times
And redo is performed several times
Then undo and redo should perform properly

Examples:
| category |
| Date     |
| Percent  |
