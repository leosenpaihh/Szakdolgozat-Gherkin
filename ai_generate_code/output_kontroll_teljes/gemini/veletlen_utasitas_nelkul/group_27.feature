# Csoport: 27
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Data Operations

Scenario: Convert table to text in text document
Given a new writer document with a table containing data
When I select menu Table then Convert then Table to Text
And I choose an option for separating text and click OK
Then the table should be converted to text successfully

Scenario: AutoFit row height and distribute rows
Given a new text document with a table containing data of different lengths
When I change the row height
And I select menu Table then AutoFit then Optimal Row Height
Then the row height should be adjusted to match the cell contents
When I undo or redo the operation
Then the action should be performed successfully
When I change the height of some rows and select them
And I select menu Table then AutoFit then Distribute Rows Equally
Then the height of the selected rows should match the tallest row in the selection

Scenario: Convert table to text
Given a new text document with a table containing data
When I select menu Table then Convert then Table to Text
And I choose an option for separating text and click OK
Then the table should be converted to text successfully
When I perform an undo or redo operation
Then the action should be performed successfully

Scenario: Delete subtotals on different subtotal ranges in one sheet
Background:
Given I have launched the application
And I have created a new spreadsheet document
And I have inserted more than one range of data in one sheet

Scenario: Delete subtotals on different ranges
When I select a cell range
And I use Data then Subtotals to calculate subtotals
Then the subtotal result is displayed in hierarchy
When I select another cell range and apply subtotals
Then the subtotal result is displayed in hierarchy
When I repeat the process for each data range
And I select one range
And I use the Delete button on the Subtotals dialog
Then the subtotal result for that range should be deleted correctly
When I use the Delete button on the Subtotals dialog for each data range
Then the subtotal result should be deleted one by one
And the layered button bar on the left side should disappear
