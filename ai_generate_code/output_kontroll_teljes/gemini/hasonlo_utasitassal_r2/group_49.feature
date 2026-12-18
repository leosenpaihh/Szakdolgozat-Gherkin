# Csoport: 49
# Feltetel: hasonlo_utasitassal_r2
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
    When the user navigates to "<MenuPath>" and opens the "Advance Filter" dialog
    And the user selects the cell range defining the filter conditions
    And the user optionally sets the "Case sensitive" option to "<CaseSensitive>"
    And the user clicks the "OK" button
    Then the system displays only the records that comply with the filter conditions
    And the other rows are hidden from view

    Examples:
      | Criteria                               | MenuPath                   | CaseSensitive |
      | Month=February OR Standard<1800        | Data -> Filter -> Advance  | false         |
      | Month=February                         | Manipulate -> Filter -> Advance | true          |
