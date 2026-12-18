# Csoport: 49
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filter Functionality

  Scenario: Support for filtering with 1024 columns
    Given I have opened the sample file
    When I copy the column headers to an empty area and enter the criteria "Month='February' or Standard < 1800"
    And I select the records to be filtered
    And I click "Data -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When I select the cell range that defines the filter conditions
    And I click "OK"
    Then only the records that comply with the filter conditions are displayed and other rows are hidden

  Scenario: Advanced Filter with Case Sensitive option
    Given I have opened the sample file
    When I copy the column headers to an empty area and enter the criteria "Month='February'"
    And I select the records to be filtered
    And I click "Manipulate -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When I select the cell range that defines the filter conditions
    And I click the "more" button and check the "Case sensitive" checkbox
    And I click "OK"
    Then only the records that comply with the filter conditions are displayed and other rows are hidden
