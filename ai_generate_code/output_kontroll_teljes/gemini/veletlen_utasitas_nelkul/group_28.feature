# Csoport: 28
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Apache OpenOffice Table Operations

Scenario: Create and save table
Given AOO is open
When I insert a table with 5 rows and 4 columns
Then the table should be inserted successfully
And the table row count should be 5
And the table column count should be 4
And I close AOO successfully

Feature: Spreadsheet Data Sorting

Scenario: Multiple sort data overlap
Given I launch the application and create a spreadsheet document
When I input data into the document
And I set focus in the data range and click Data then Sort
Then the Sort dialog should pop up
When I select an item in the Sort by list and choose Ascending
Then the data should be sorted according to the setting
When I undo and redo several times
Then it should work correctly
When I input another data into the same sheet
And I set focus in the second data range and click Data then Sort
Then the Sort dialog should pop up
When I select an item in the Sort by list and choose Ascending
Then the data should be sorted according to the setting
And I save and close the document
When I reopen the document
Then the sort should not be lost

Feature: Spreadsheet Advanced Filter

Scenario: Support 1024 Columns Data Advanced Filter
Given I open the sample file
When I copy the column headers to an empty area
And I enter the filter criteria in a row beneath the headers
And I select the records to be filtered
And I click Data then Filter then Advance Filter
Then the Advance Filter dialog should appear
When I select the cell range that defines the filter conditions
And I click OK
Then only the records that comply with the filter conditions should be displayed

Feature: Spreadsheet Fill Function

Scenario: Extend Fill Direction Up
Given I have a new spreadsheet
When I select some cells in one row and choose Edit then Fill
Then the Up menu item should be disabled
When I input data into some cells and select a range
And I choose Edit then Fill then Up
Then the selected range should be properly filled with the bottom most cells
When I repeat these steps with different contents and ranges
Then the contents should be copied correctly
When I perform multiple undo and redo actions
Then undo and redo should perform properly
And I save and close the file
When I re-open the file
Then the filled contents should be saved properly

Feature: Spreadsheet Advanced Filter Case Sensitivity

Scenario: Core Function Data Filter Advance Filter Case Sensitive
Given I open the sample file
When I copy the column headers to an empty area
And I enter the filter criteria
And I select the records to be filtered
And I click Manipulate then Filter then Advance Filter
Then the Advance Filter dialog should appear
When I select the cell range that defines the filter conditions
And I click the more button and check Case sensitive
And I click OK
Then only the records that comply with the filter conditions should be displayed
