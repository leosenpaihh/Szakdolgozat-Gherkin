# Csoport: 28
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-90_Table-Create_table.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Table Create and Advanced Filter Tests

Scenario: AOOTest-90 Create table and verify persistence
  Given Open AOO
  When Insert a table:5 rows,4 columns
  Then table can be inserted successfully.
  And table row count is 5,column count is 4.
  When Close AOO
  Then Can close AOO successflly

Scenario: AOOTest-347 Multiple sort data overlap
  Given Launch application then create a sc document.
  And Input some data into document.
  When Set focus in this data range and click Data-)Sort.
  Then Sort dialog pops up.
  When Select an item in 'Sort by' list then choose Ascending.
  Then Verify data is sorted according to the setting.
  When Undo * Redo for several times.
  Then Work correctly.
  When Input another data into same sheet.
  And Set focus in data2 and click Data-)Sort.
  Then Sort dialog pops up.
  When Select an item in 'Sort by' list then choose Ascending.
  Then Verify data is sorted according to the setting.
  When Save * close document.
  And Reopen document.
  Then Sort is not lost.

Scenario: AOOTest-320 Support 1024ColumnsData Filter Advance Filter
  Given Open the sample file
  When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR.) For example, the right table represents the filter criteria is 'Month='February' or Standard(1800'.
  And Select the records to be filtered.(the cell range inputted in step1)
  And Click 'Data -) Filter -) Advance Filter'.
  Then The 'Advance Filter' dialog appears.
  When Select the cell range that defines the filter conditions.(the cell range input in step2)
  Then Specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed.
  When Click 'OK' button.
  Then only the records that comply the filter conditions are displayed. The other rows are hidden from view.

Scenario: AOOTest-716 Extend Fill Direction Up
  Given New a spreadsheet.
  Then New spreadsheet is created.
  When Select some cells in one row, then choose 'Edit -) Fill'.
  Then Up menu item should be disabled.
  When Input data, texts into some cells (in one row, or several rows), then select a range that covers these cells.
  Then Contents are input properly.
  When Choose 'Edit -) Fill -) Up'.
  Then Selected range is properly filled - contents of the bottom most cells are copied into those selected above, original contents in those cells are overwritten.
  When Repeat steps 3 and 4 several times, try different contents, and different cell ranges.
  Then Ditto.
  When Undo several times, then redo several times.
  Then Undo and redo should perform properly.
  When Save and close file.
  And Re-open the file.
  Then Filled contents should be saved properly.

Scenario: AOOTest-319 Advance Filter Case sensitive
  Given Open the sample file.
  When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR.) For example, the right table represents the filter criteria is 'Month='February'.
  And Select the records to be filtered.(the cell range inputted in step1)
  And Click 'Manipulate -) Filter -) Advance Filter'.
  Then The 'Advance Filter' dialog appears.
  When Select the cell range that defines the filter conditions.(the cell range input in step2)
  Then Specify that only rows which either have the value 'February' in the column 'Month' will be displayed.
  When Click the 'more' button ,check the check box 'Case sensitive' in the group 'Options'.
  And Click 'OK' button.
  Then only the records that comply the filter conditions are displayed. The other rows are hidden from view. In our example, only the second record is displayed.
