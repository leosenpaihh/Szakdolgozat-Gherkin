# Csoport: 15
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: Spreadsheet Subtotals Functionality

Scenario: Verify subtotal result when no column is selected for Group by
Given I launch the application
And I create a new spreadsheet document
And I insert data for Subtotals
When I select the cell range for subtotals
And I click Data then Subtotals
Then the Subtotal dialog appears with the first column label as the default value in Group by
When I select -none- in the Group by combo box on each tab page
And I ensure no check boxes are checked in the Calculate subtotals for box on all tab pages
And I click OK button
Then there is no subtotal result displayed

Feature: Writer Table Alignment and Margins

Scenario: Test set table alignment and margin with page
Given I open AOO
When I create a new writer document
And I insert a table and set table alignment as manual with spacing to page
And I repeat the setting for 5 times with alignments as automatic, center, left, right, and from left
And I save the document as odt
And I close and reopen the document
Then the table alignment and spacing to margin match the settings
And I close AOO

Feature: Sort Options

Scenario: Sort columns left to right
Given I launch the application
And I create a new spreadsheet document
When I input data in one row
And I open the Sort dialog
And I select Left to right in Options and check range contains row labels
Then the data is sorted by the selected item ascending from left to right
When I perform Undo and Redo for several times
Then the operations work correctly
When I save and close the document
And I reopen the document
Then the sort is not lost
