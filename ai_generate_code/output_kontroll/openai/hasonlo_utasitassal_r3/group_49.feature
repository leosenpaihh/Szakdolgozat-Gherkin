# Csoport: 49
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-320_Support_1024ColumnsData_-Filter_-Advance_Filter.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html

Feature: Advance Filter Functionality

  Background:
    Given I have opened the sample file

  Scenario Outline: Apply advance filter with specific criteria
    When I copy the column headers to an empty area of the sheet
    And I enter the criteria below the headers
    And I select the records to be filtered
    And I click "<filter_menu>"
    Then the "<filter_dialog>" dialog appears
    And I select the cell range that defines the filter conditions
    And I specify that only rows which satisfy the criteria will be displayed
    And I click "<action_button>"
    Then only the records that comply with the filter conditions are displayed
    And the other rows are hidden from view

  Examples:
    | filter_menu                         | filter_dialog       | action_button |
    | Data -) Filter -) Advance Filter   | Advance Filter      | OK            |
    | Manipulate -) Filter -) Advance Filter | Advance Filter    | OK            |

  Scenario: Filter by case sensitivity
    Given I follow the steps outlined in the previous scenario
    When I click 'more' button and check the 'Case sensitive' checkbox
    Then the records displayed comply with the case-sensitive criteria
