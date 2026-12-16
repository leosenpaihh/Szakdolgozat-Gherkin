# Cluster: 49
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
Feature: Advanced Filter with 1024 columns data

  Scenario: Filter records using advanced filter criteria
    Given the sample file is open
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered using the cell range inputted in step 1
    And I click Data - Filter - Advance Filter
    Then the Advance Filter dialog appears
    When I select the cell range that defines the filter conditions using the cell range input in step 2
    And I click the OK button
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

# Source: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
Feature: Core Function Data - Filter - Advance Filter - Case sensitive

Scenario: Apply an advanced filter with case sensitivity
  Given I open the sample file
  And I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
  And I enter the criteria for the filter in a row beneath the headers
  When I select the records to be filtered
  And I click "Manipulate -) Filter -) Advance Filter"
  Then the "Advance Filter" dialog appears
  When I select the cell range that defines the filter conditions
  And I specify that only rows which either have the value "February" in the column "Month" will be displayed
  And I click the "more" button and check the check box "Case sensitive" in the group "Options"
  And I click "OK" button
  Then only the records that comply the filter conditions are displayed
  And the other rows are hidden from view
  And only the second record is displayed

