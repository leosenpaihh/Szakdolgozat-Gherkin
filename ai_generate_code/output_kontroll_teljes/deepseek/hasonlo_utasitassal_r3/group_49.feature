# Csoport: 49
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filter

  Scenario Outline: Apply advanced filter with OR criteria
    Given the sample file is open
    And column headers of the sheet range to be filtered are copied into an empty area of the sheet
    And the filter criteria are entered in a row beneath the headers
    And the records to be filtered are selected
    When the user clicks "Data -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When the user selects the cell range that defines the filter conditions
    And clicks the "OK" button
    Then only the records that comply with the filter conditions are displayed and the other rows are hidden

  Scenario Outline: Apply advanced filter with case sensitivity
    Given the sample file is open
    And column headers of the sheet range to be filtered are copied into an empty area of the sheet
    And the filter criteria are entered in a row beneath the headers
    And the records to be filtered are selected
    When the user clicks "Manipulate -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When the user selects the cell range that defines the filter conditions
    And clicks the "more" button and checks the "Case sensitive" checkbox in the "Options" group
    And clicks the "OK" button
    Then only the records that comply with the filter conditions are displayed and the other rows are hidden
