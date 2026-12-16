# Cluster: 49
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Advanced Filter Functionality

  Background:
    Given the sample file is open

  Scenario Outline: Apply advanced filter with specified criteria
    When I copy the column headers of the sheet ranges to be filtered into an empty area of the sheet
    And I enter the criteria for the filter in a row beneath the headers
    And I select the records to be filtered
    And I click "<menu_path>"
    Then the "Advance Filter" dialog appears
    And I select the cell range that defines the filter conditions
    And I specify that only rows which <condition> will be displayed
    And I click "<button>"
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Examples:
    | menu_path                           | condition                                                | button                   |
    | Data -) Filter -) Advance Filter   | either have the value 'February' in the Month cells OR a value under 1800 in the Standard cells |
    | Manipulate -) Filter -) Advance Filter | have the value 'February' in the column 'Month'       | more button, check case sensitive, OK button |