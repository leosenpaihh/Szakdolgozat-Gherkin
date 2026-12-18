# Csoport: 28
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: AOO Functionality Tests

  Background:
    Given the user has opened AOO

  Scenario: Verify table can be inserted and rows/columns counted
    When the user inserts a table with 5 rows and 4 columns
    Then the table can be inserted successfully
    And the table row count is 5
    And the column count is 4
    When the user saves the file as an ODT, closes AOO, and reopens it
    Then the inserted table should be present

  Scenario Outline: Test sorting functionality with multiple data sets
    Given the application is launched and a document is created
    When data is input into the document
    And the focus is set in the data range and the user clicks Data -> Sort
    Then the sort dialog pops up
    When the user selects an item in 'Sort by' list and chooses Ascending
    Then the data should be sorted according to the setting
    When the user undoes and redoes the sort several times
    Then the functionality should work correctly
    When additional data is input into the same sheet
    And the focus is set in the new data range and data is sorted
    Then the sort dialog pops up again
    When the user selects an item in 'Sort by' list and chooses Ascending
    Then the data should be sorted according to the setting
    When the document is saved and closed
    And the document is reopened
    Then the sort should not be lost

  Scenario: Verify advanced filter functionality for 1024 columns data
    Given the sample file is opened
    When the user copies the column headers and enters filter criteria
    Then the records to be filtered should be selected
    When the user clicks Data -> Filter -> Advanced Filter
    Then the advanced filter dialog appears
    When the user selects the range defining the filter conditions
    And the user clicks the OK button
    Then only the records complying with the filter conditions are displayed

  Scenario: Verify automatic fill direction up
    Given a new spreadsheet is created
    When the user selects some cells in one row and tries to choose Edit -> Fill
    Then the Up menu item should be disabled
    When data is input into some cells and a range covering these cells is selected
    Then the contents should be input properly
    When the user chooses Edit -> Fill -> Up
    Then the selected range should be filled with contents of the bottom most cells
    When the user repeats these steps with different contents and ranges
    Then the results should be consistent
    When the user undoes and redoes several times
    Then undo and redo should perform properly
    When the file is saved and closed
    And the file is reopened
    Then the filled contents should be saved properly

  Scenario: Verify case-sensitive advanced filter
    Given the sample file is opened
    When the user copies the column headers and enters filter criteria
    Then the records to be filtered should be selected
    When the user clicks Manipulate -> Filter -> Advanced Filter
    Then the advanced filter dialog appears
    When the user selects the range defining the filter conditions
    And the user clicks the 'more' button and checks 'Case sensitive'
    And the user clicks the OK button
    Then only the records that comply with the case-sensitive filter conditions are displayed
