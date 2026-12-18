# Csoport: 117
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals

Scenario: Delete subtotals on different subtotal ranges in one sheet
Given I launch the application
And I create a new spreadsheet document
And I insert more than one range of data in the sheet
When I select a cell range and apply subtotals using Data - Subtotals
And I select another cell range and apply subtotals
And I repeat the subtotal process for each data range
And I select one range
And I use the Delete button on the Subtotals dialog for this range
Then the subtotal result for that range is deleted correctly
When I use the Delete button on the Subtotals dialog for each remaining data range
Then the subtotal results are deleted one by one
And the layered button bar on the left side disappears

Scenario Outline: Perform subtotals on multiple ranges
Given I launch the application
And I create a new spreadsheet document
And I insert multiple ranges of data including <Data>
When I select a cell range and click Data - Subtotals to apply subtotal settings
Then the subtotal result is displayed in hierarchy
When I select another cell range and repeat the subtotal process
Then the subtotal result is displayed in hierarchy
And the layered bar on the left side is shown correctly

Examples:
| Data |
| Level, Code, No., Team Name, BS, 20, 4, B, Elle, BS, 20, 6, C, Sweet, BS, 20, 2, A, Chcomic, CS, 30, 5, A, Ally, MS, 10, 1, A, Joker, MS, 10, 3, B, Kevin |
