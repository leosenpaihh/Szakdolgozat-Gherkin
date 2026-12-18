# Csoport: 49
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advance Filter

  Scenario: AOOTest-320 Support 1024 Columns Data - Filter - Advance Filter
    Given Open the sample file
    And Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR.) For example, the right table represents the filter criteria is 'Month='February' or Standard(1800'
    And Select the records to be filtered (the cell range inputted in step 1)
    When Click 'Data -> Filter -> Advance Filter'
    Then The 'Advance Filter' dialog appears
    When Select the cell range that defines the filter conditions (the cell range input in step 2)
    And Specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed
    And Click 'OK' button
    Then only the records that comply the filter conditions are displayed. The other rows are hidden from view

  Scenario: AOOTest-319 CoreFunctionData - Filter - Advance Filter Case sensitive
    Given Open the sample file
    And Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR.) For example, the right table represents the filter criteria is 'Month='February'
    And Select the records to be filtered (the cell range inputted in step 1)
    When Click 'Manipulate -> Filter -> Advance Filter'
    Then The 'Advance Filter' dialog appears
    When Select the cell range that defines the filter conditions (the cell range input in step 2)
    And Specify that only rows which either have the value 'February' in the column 'Month' will be displayed
    And Click the 'more' button, check the check box 'Case sensitive' in the group 'Options'
    And Click 'OK' button
    Then only the records that comply the filter conditions are displayed. The other rows are hidden from view. In our example, only the second record is displayed
