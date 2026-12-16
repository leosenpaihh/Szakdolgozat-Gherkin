# Cluster: 49
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Advanced Filter

  Scenario Outline: Apply advanced filter with specified criteria
    Given the sample file "<sample_file>" is open
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click "<menu_path>"
    Then the 'Advance Filter' dialog appears
    When I select the cell range that defines the filter conditions
    And I specify the filter conditions "<filter_conditions>"
    And I click 'OK' button
    Then only the records that comply the filter conditions are displayed
    And the other rows are hidden from view

    Examples:
      | sample_file | menu_path | filter_conditions |
      | AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html | Data -) Filter -) Advance Filter | only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed |
      | AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html | Manipulate -) Filter -) Advance Filter | only rows which either have the value 'February' in the column 'Month' will be displayed |

  Scenario: Apply advanced filter with case sensitive option
    Given the sample file "AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html" is open
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click "Manipulate -) Filter -) Advance Filter"
    Then the 'Advance Filter' dialog appears
    When I select the cell range that defines the filter conditions
    And I specify that only rows which either have the value 'February' in the column 'Month' will be displayed
    And I click the 'more' button
    And I check the check box 'Case sensitive' in the group 'Options'
    And I click 'OK' button
    Then only the records that comply the filter conditions are displayed
    And the other rows are hidden from view
    And only the second record is displayed