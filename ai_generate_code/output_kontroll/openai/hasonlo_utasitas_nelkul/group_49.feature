# Csoport: 49
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filtering in Data

  Background:
    Given I have opened the sample file

  Scenario: Support for filtering with 1024 columns data
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet 
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click 'Data -) Filter -) Advance Filter'
    Then the 'Advance Filter' dialog appears
    When I select the cell range that defines the filter conditions
    And I specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed
    And I click 'OK' button
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Scenario: Advance filter with case sensitivity
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet 
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click 'Manipulate -) Filter -) Advance Filter'
    Then the 'Advance Filter' dialog appears
    When I select the cell range that defines the filter conditions
    And I specify that only rows which either have the value 'February' in the column 'Month' will be displayed
    And I click the 'more' button 
    And I check the check box 'Case sensitive' in the group 'Options'
    And I click 'OK' button
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view
    And in our example, only the second record is displayed
