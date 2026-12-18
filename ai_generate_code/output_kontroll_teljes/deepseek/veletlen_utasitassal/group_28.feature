# Csoport: 28
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Spreadsheet Table and Filter Operations

  Scenario: Insert and save a table in a spreadsheet document
    Given AOO is open
    When I insert a table with 5 rows and 4 columns
    Then the table is inserted successfully
    And the table row count is 5 and column count is 4
    When I save the document as an ODT file, close and reopen it
    Then the inserted table and its row and column counts are preserved
    And AOO can be closed successfully

  Scenario: Multiple sort data overlap
    Given I launch the application and create a spreadsheet document
    And I input some data into the document
    When I set focus in the data range and click Data - Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I undo and redo several times
    Then undo and redo work correctly
    When I input another data set into the same sheet
    And I set focus in data2 and click Data - Sort
    Then the Sort dialog pops up
    When I select an item in the Sort by list and choose Ascending
    Then the data is sorted according to the setting
    When I save and close the document
    And I reopen the document
    Then the sort is not lost

  Scenario: Advanced filter with 1024 columns data
    Given I open the sample file
    And I copy the column headers of the sheet ranges to be filtered into an empty area and enter the criteria beneath the headers
    And I select the records to be filtered
    When I click Data - Filter - Advance Filter
    Then the Advance Filter dialog appears
    When I select the cell range that defines the filter conditions specifying rows with value February in Month cells OR value under 1800 in Standard cells
    And I click OK
    Then only the records that comply with the filter conditions are displayed and the other rows are hidden

  Scenario: Fill direction up
    Given I create a new spreadsheet
    When I select some cells in one row and choose Edit - Fill
    Then the Up menu item is disabled
    When I input data and texts into some cells and select a range covering these cells
    Then the contents are input properly
    When I choose Edit - Fill - Up
    Then the selected range is properly filled with the contents of the bottom most cells copied into those selected above and original contents overwritten
    When I repeat the fill steps several times with different contents and cell ranges
    Then the fill behaves the same each time
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I reopen the file
    Then the filled contents are saved properly

  Scenario: Advanced filter case sensitive
    Given I open the sample file
    And I copy the column headers of the sheet ranges to be filtered into an empty area and enter the criteria beneath the headers
    And I select the records to be filtered
    When I click Manipulate - Filter - Advance Filter
    Then the Advance Filter dialog appears
    When I select the cell range that defines the filter conditions specifying rows with value February in the Month column
    And I click the more button and check the Case sensitive checkbox in the Options group
    And I click OK
    Then only the records that comply with the filter conditions are displayed and the other rows are hidden
    And only the second record is displayed
