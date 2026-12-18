# Csoport: 27
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Data Operations

Background:
Given a new document is opened

Scenario Outline: Convert table to text in a text document
Given a table with data exists in the document
When I select "Table" then "Convert" then "Table to Text"
And I choose "<option>" for separator and click "OK"
Then the table should be converted to text successfully
And the operation should support "Undo/Redo"

Examples:
| option |
| Tabs |
| Semicolons |
| Paragraphs |
| Spaces |

Scenario: AutoFit table rows in a text document
Given a table with data of different lengths exists in a text document
When I change the row height
And I select "Table" then "AutoFit" then "Optimal Row Height"
Then the row height should be adjusted to match cell contents
And the operation should support "Undo/Redo"
When I select multiple rows with different heights
And I select "Table" then "AutoFit" then "Distribute Rows Equally"
Then the selected rows should be adjusted to match the height of the tallest row

Scenario: Manage subtotals on multiple data ranges in a spreadsheet
Given a spreadsheet with multiple ranges of data
When I select a range and apply "Data" then "Subtotals"
Then the subtotal result should be displayed in hierarchy
When I repeat the process for each data range
Then all ranges should display subtotal hierarchies
When I select a range and use the "Delete" button in the "Subtotals" dialog
Then the subtotal for that range should be deleted
When I delete subtotals for all remaining ranges
Then all subtotal results should be removed and the layered button bar should disappear
