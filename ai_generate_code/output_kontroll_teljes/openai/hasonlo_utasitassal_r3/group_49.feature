# Csoport: 49
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filter Functionality

  Background:
    Given I have opened the sample file

  Scenario Outline: Apply advanced filter with specified criteria
    Given I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    When I click on "<filter_menu>"
    Then the "Advanced Filter" dialog appears
    And I select the cell range that defines the filter conditions
    And I specify that only rows which <conditions> will be displayed
    When I click "<button>"
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Examples:
    | filter_menu                                      | conditions                                                                               | button     |
    | Data -) Filter -) Advanced Filter                | have the value 'February' in the Month cells OR a value under 1800 in the Standard cells | OK         |
    | Manipulate -) Filter -) Advanced Filter         | have the value 'February' in the column 'Month'                                        | OK         |
    | Manipulate -) Filter -) Advanced Filter         | zero                                                                                    | more       |
    | Manipulate -) Filter -) Advanced Filter         | zero                                                                                    | OK         |
