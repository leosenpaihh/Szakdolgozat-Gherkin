# Csoport: 28
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Table and Filter Operations in AOO

  Background:
    Given Open AOO

  Scenario: Test inserting a table and checking its count
    When Insert a table:5 rows,4 columns
    Then table can be inserted successfully
    And table row count is 5
    And column count is 4
    When Close AOO
    Then Can close AOO successfully

  Scenario: Multiple sort data with overlap
    When Launch application then create a sc document
    And Input some data into document
    And Set focus in this data range and click Data-)Sort
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Undo * Redo for several times
    Then Work correctly
    When Input another data into same sheet
    And Set focus in data2 and click Data-)Sort
    Then Sort dialog pops up
    When Select an item in 'Sort by' list then choose Ascending
    Then Verify data is sorted according to the setting
    When Save * close document
    And Reopen document
    Then Sort is not lost

  Scenario: Advance filter with 1024 columns data
    When Open the sample file
    Then Month is displayed
    When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet and enter the criteria for the filter
    Then Month is displayed
    When Select the records to be filtered
    And Click 'Data -) Filter -) Advance Filter'
    Then The 'Advance Filter' dialog appears
    When Select the cell range that defines the filter conditions
    Then Specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed
    When Click 'OK' button
    Then only the records that comply with the filter conditions are displayed

  Scenario: Filtering case sensitive data
    When Open the sample file
    Then Month is displayed
    When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet and enter the criteria for the filter
    Then Month is displayed
    When Select the records to be filtered
    And Click 'Manipulate -) Filter -) Advance Filter'
    Then The 'Advance Filter' dialog appears
    When Select the cell range that defines the filter conditions
    Then Specify that only rows which either have the value 'February' in the column 'Month' will be displayed
    When Click the 'more' button, check the check box 'Case sensitive' in the group 'Options'
    When Click 'OK' button
    Then only the records that comply with the filter conditions are displayed and the other rows are hidden from view
