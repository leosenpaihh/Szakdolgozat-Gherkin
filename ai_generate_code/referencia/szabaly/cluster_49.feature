# Cluster: 49
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 49

# Source: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
    Scenario: AOOTest-320 Support 1024ColumnsData -Filter -Advance Filter
        Given Open the sample file
        When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR. ) For example, the right table represents the filter criteria is 'Month='February' or Standard(1800'.
        When Select the records to be filtered.(the cell range inputted in step1)
        When Click 'Data -) Filter -) Advance Filter'.
        When Select the cell range that defines the filter conditions.(the cell range input in step2)
        When Click 'OK' button.
        Then only the records that comply the filter conditions are displayed. The other rows are hidden from view.

# Source: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
    Scenario: AOOTest-319 CoreFunctionData -Filter -Advance Filter Case sensitive
        Given Open the sample file.
        When Copy the column headers of the sheet ranges to be filtered into an empty area of the sheet, and then enter the criteria for the filter in a row beneath the headers. (Horizontally arranged data in a row will always be logically connected with AND, and vertically arranged data in a column will always be logically connected with OR. ) For example, the right table represents the filter criteria is 'Month='February'.
        When Select the records to be filtered.(the cell range inputted in step1)
        When Click 'Manipulate -) Filter -) Advance Filter'.
        When Select the cell range that defines the filter conditions.(the cell range input in step2)
        When Click the 'more' button ,check the check box 'Case sensitive' in the group 'Options'.
        When Click 'OK' button.
        Then only the records that comply the filter conditions are displayed. The other rows are hidden from view. In our example, only the second record is displayed.
