# Csoport: 15
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: Spreadsheet and Document Operations

Scenario: Subtotals calculation with no grouping selected
Given I launch the application
And I create a new spreadsheet document
And I insert data for Subtotals
When I open the Subtotal dialog
And I select -none- in the Group by combo box for all tabs
And I ensure no check boxes are checked in the Calculate subtotals for box
And I click OK
Then there is no subtotal result displayed

Scenario Outline: Set table alignment and margin properties
Given I have a writer document open
When I insert a table
And I set the table alignment and spacing to <alignment>
And I save the document to ODT
And I close and reopen the document
Then the table alignment and spacing properties should remain the same
Examples:
| alignment |
| manual |
| automatic |
| center |
| left |
| right |
| from left |

Scenario: Sort columns left to right
Given I launch the application and create a spreadsheet document
And I input data in a row
When I open the Sort dialog
And I select Left to right in Options
And I check that the range contains row labels
Then the data should be sorted ascending from left to right
When I perform Undo and Redo operations
Then the operations should work correctly
When I save, close, and reopen the document
Then the sort configuration should be preserved
