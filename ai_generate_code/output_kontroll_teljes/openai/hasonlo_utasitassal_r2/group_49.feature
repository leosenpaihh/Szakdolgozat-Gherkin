# Csoport: 49
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advanced Filtering in Spreadsheet

  Background: 
    Given the sample file is open 

  Scenario Outline: Applying advanced filter with criteria
    When I copy the column headers to an empty area
    And I enter the criteria for the filter
    And I select the records to be filtered
    And I click on "<menu_path>"
    Then the 'Advance Filter' dialog appears
    And I select the cell range that defines the filter conditions
    And I specify that only rows which meet the criteria will be displayed
    And I click "<ok_button>"
    Then only the records that comply with the filter conditions are displayed
    
  Examples: 
    | menu_path                           | ok_button        | criteria                                             |
    | Data -) Filter -) Advance Filter   | OK               | 'February' in Month OR Standard < 1800            |
    | Manipulate -) Filter -) Advance Filter | OK            | 'February' in Month (case sensitive)               |
