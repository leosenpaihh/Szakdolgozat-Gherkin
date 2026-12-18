# Csoport: 49
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advance Filter Functionality

  Background:
    Given the sample file is opened

  Scenario: Filter records based on month and standard
    Given the column headers are copied to an empty area of the sheet
    And the criteria for the filter is entered beneath the headers
    When the records to be filtered are selected
    And "Data -) Filter -) Advance Filter" is clicked
    Then the 'Advance Filter' dialog appears
    When the cell range that defines the filter conditions is selected
    And the criteria to display rows with the value 'February' in the Month cells OR a value under 1800 in the Standard cells is specified
    When the 'OK' button is clicked
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Scenario: Case sensitive filter for month
    Given the column headers are copied to an empty area of the sheet
    And the criteria for the filter is entered beneath the headers
    When the records to be filtered are selected
    And "Manipulate -) Filter -) Advance Filter" is clicked
    Then the 'Advance Filter' dialog appears
    When the cell range that defines the filter conditions is selected
    And the criteria to display rows with the value 'February' in the Month column is specified
    And the 'more' button is clicked
    And the 'Case sensitive' checkbox is checked in the group 'Options'
    When the 'OK' button is clicked
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view
    And only the second record is displayed
