# Cluster: 49
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
Feature: Advance Filter for 1024 Columns Data

  Background:
    Given the sample file is opened

  Scenario: Apply advance filter based on criteria
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click 'Data - Filter - Advance Filter'
    And I select the cell range that defines the filter conditions
    And I specify that only rows which either have the value 'February' in the Month cells OR a value of under 1800 in the Standard cells will be displayed
    And I click the 'OK' button
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

# Source: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
Feature: Advance Filter Case Sensitivity

  Background:
    Given the sample file is opened

  Scenario: Apply case-sensitive filter on month
    When the column headers of the sheet ranges to be filtered are copied into an empty area of the sheet
    And the criteria for the filter is entered in a row beneath the headers
    And the cell range to be filtered is selected
    And "Manipulate -) Filter -) Advance Filter" is clicked
    Then the "Advance Filter" dialog appears
    When the cell range that defines the filter conditions is selected
    And the option for "Case sensitive" is checked
    And "OK" button is clicked
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view
    And only the second record is displayed

