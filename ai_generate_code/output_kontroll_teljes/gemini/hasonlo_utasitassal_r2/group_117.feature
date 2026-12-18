# Csoport: 117
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals Management

Background:
Given the application is launched
And a new spreadsheet document is created
And multiple distinct data ranges are inserted into the sheet

Scenario: Perform and delete subtotals on multiple ranges
Given a cell range is selected for subtotaling
When the user applies subtotal via Data Subtotals
Then the subtotal result is displayed in hierarchy
And the user repeats the process for other data ranges
And the subtotal results are displayed for each range
When the user selects one range and deletes the subtotal
Then the subtotal result for that range is deleted correctly
When the user deletes subtotals on all remaining ranges
Then the subtotal results are deleted one by one
And the layered button bar on the left side disappears

Scenario Outline: Verify layered subtotal display for multiple ranges
Given a cell range is selected
When the user applies subtotal via Data Subtotals
Then the subtotal result is displayed in hierarchy according to <option>
And the layered bar on the left side is shown correctly

Examples:
| option |
| default |
