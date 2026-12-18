# Csoport: 49
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filtering in Spreadsheet

  Background:
    Given the sample file is opened

  Scenario Outline: Apply advanced filter with specified criteria
    When the column headers are copied to an empty area
    And criteria for the filter are entered below the headers
    And the records to be filtered are selected from the specified cell range
    And the 'Advance Filter' dialog is opened
    And the cell range defining the filter conditions is selected
    And the filter criteria are specified as "<criteria>"
    And the 'OK' button is clicked
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Examples:
    | criteria                                           |
    | Month='February' or Standard<1800                |
    | Month='February' (case sensitive)                |
