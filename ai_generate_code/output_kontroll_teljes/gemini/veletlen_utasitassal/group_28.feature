# Csoport: 28
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: AOO Spreadsheet Functionality

Background:
  Given the application is open

Scenario: Create and verify table in ODT file
  When I insert a table with 5 rows and 4 columns
  Then the table is inserted successfully
  And the table row count is 5 and column count is 4
  When I save the file as ODT, close and reopen it
  Then the table exists with 5 rows and 4 columns
  And I can close the application successfully

Scenario: Sort data with multiple ranges
  Given I have a spreadsheet with data
  When I select the data range and click Data then Sort
  Then the Sort dialog pops up
  When I select an item in Sort by list and choose Ascending
  Then the data is sorted accordingly
  When I perform Undo and Redo multiple times
  Then the operations work correctly
  When I add new data and perform Sort again
  Then the Sort dialog pops up and sorting works
  When I save and reopen the document
  Then the sort configuration is preserved

Scenario: Perform advanced filtering
  Given I have a spreadsheet with sample data
  When I copy column headers and enter filter criteria
  And I select the records to be filtered
  And I click Data then Filter then Advance Filter
  Then the Advance Filter dialog appears
  When I select the cell range that defines the filter conditions
  And I click OK
  Then only records that comply with the filter conditions are displayed

Scenario Outline: Extend fill direction up
  Given I have a new spreadsheet
  When I select cells in one row
  And I choose Edit then Fill then Up
  Then the Up menu item is disabled
  When I input data into <Rows> rows and <Columns> columns
  And I select a range covering these cells
  And I choose Edit then Fill then Up
  Then the selected range is properly filled with contents from the bottom cells
  And the original contents are overwritten

  Examples:
  | Rows | Columns |
  | 2    | 1       |
  | 3    | 3       |

Scenario: Advanced Filter with case sensitivity
  Given I have a sample file with data
  When I copy column headers and enter filter criteria for Month
  And I select the records to be filtered
  And I click Manipulate then Filter then Advance Filter
  Then the Advance Filter dialog appears
  When I select the cell range for filter conditions
  And I click the More button
  And I check the Case sensitive option
  And I click OK
  Then only records that comply with the filter conditions are displayed based on case sensitivity
