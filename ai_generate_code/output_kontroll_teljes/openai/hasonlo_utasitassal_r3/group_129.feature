# Csoport: 129
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Auto Filter Functionality in Spreadsheet

  Background:
    Given I have created a spreadsheet document

  Scenario Outline: Apply Auto Filter with different options
    Given I input a list of numbers in a column and a label in the first cell of the data range
    And I select all of them
    When I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select <filter_option> in the popped list box
    Then <expected_result>

  Examples:
    | filter_option       | expected_result                                                                                   |
    | 'Standard Filter'   | Pop up 'Standard Filter' dialog                                                                   |
    | 'Specific Data'     | Only row that specific data in it is shown                                                        |
    | 'Top 10'            | Only the numbers in top 10 are displayed and only Data objects in top 10 are displayed in chart   |

  Scenario: Create chart with user-defined data and apply Auto Filter
    Given I input a list of numbers in a column and a label in the first cell of the data range
    And I select all of them
    When I select main menu 'Insert -) Chart'
    Then Chart is Created successfully
    And I select all data range again
    When I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specifical data in the popped list box
    Then only row that specifical data in it is shown and only specifical data object in chart is shown

  Scenario: Create chart with Top 10 data
    Given I input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range
    And I select all of them
    When I select 'Insert -) Chart'
    Then Chart is Created successfully
    And I select all data range again
    When I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select 'Top 10' in the popped list box
    Then only the numbers in top 10 are displayed
