# Csoport: 49
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filter functionality

  Background:
    Given the user has opened the sample spreadsheet file

  Scenario Outline: Filter data using Advanced Filter
    Given the user copies the column headers to an empty area
    And the user enters the filter criteria "<Criteria>" below the headers
    And the user selects the cell range to be filtered
    When the user clicks "Data -) Filter -) Advance Filter"
    Then the "Advance Filter" dialog appears
    When the user selects the cell range that defines the filter conditions
    And the user applies "<Options>" if necessary
    And the user clicks the "OK" button
    Then only the records that comply with the filter conditions are displayed

    Examples:
      | Criteria | Options |
      | Month='February' OR Standard<1800 | None |
      | Month='February' | Case sensitive |
