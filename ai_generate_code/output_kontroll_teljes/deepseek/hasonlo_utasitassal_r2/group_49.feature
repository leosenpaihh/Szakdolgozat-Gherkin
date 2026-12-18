# Csoport: 49
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advance Filter

  Scenario: Support 1024 columns data with advance filter
    Given the sample file "AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html" is open
    When the column headers of the sheet range to be filtered are copied into an empty area and criteria "Month=February or Standard<1800" are entered beneath the headers
    And the records to be filtered are selected
    And "Data -> Filter -> Advance Filter" is clicked
    Then the "Advance Filter" dialog appears
    When the cell range defining the filter conditions is selected
    And "OK" is clicked
    Then only records with "February" in Month or under 1800 in Standard are displayed and other rows are hidden

  Scenario: Advance filter with case sensitive option
    Given the sample file "AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html" is open
    When the column headers of the sheet range to be filtered are copied into an empty area and criteria "Month=February" are entered beneath the headers
    And the records to be filtered are selected
    And "Manipulate -> Filter -> Advance Filter" is clicked
    Then the "Advance Filter" dialog appears
    When the cell range defining the filter conditions is selected
    And the "more" button is clicked and the "Case sensitive" checkbox is checked
    And "OK" is clicked
    Then only records with "February" in the Month column are displayed and other rows are hidden
