# Csoport: 117
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals Management

Background:
Given the application is launched
And a new spreadsheet document is created
And multiple ranges of data are inserted in the same sheet

Scenario: Create and delete subtotals on multiple ranges
When I select a cell range
And I apply subtotals to the range
Then the subtotal result is displayed in hierarchy
When I select another cell range
And I apply subtotals to the range
Then the subtotal result is displayed in hierarchy
When I select a range
And I delete the subtotal using the Subtotals dialog
Then the subtotal result for that range is deleted
When I delete the subtotal for each remaining range
Then the subtotal results are deleted one by one
And the layered button bar on the left side disappears

Scenario Outline: Verify subtotal hierarchy on multiple ranges
When I select a cell range
And I apply subtotals to the range
Then the subtotal result is displayed in hierarchy
When I select another cell range
And I apply subtotals to the range
Then the subtotal result is displayed in hierarchy
And the layered bar on the left side is shown correctly
