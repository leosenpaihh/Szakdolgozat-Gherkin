# Csoport: 129
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Auto Filter functionality in spreadsheet

  Background:
    Given I have created a spreadsheet document

  Scenario: Standard Filter with data list
    Given I input a list of numbers in a column with a label in the first cell
    And I select the entire data range
    When I click 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select 'Standard Filter'
    Then the 'Standard Filter' dialog pops up
    When I set the filtering options and click OK
    Then the data should be arrayed as customized

  Scenario Outline: Filter data with chart
    Given I input a list of numbers in a column with a label in the first cell
    And I select the entire data range
    And I insert a chart
    And I select the entire data range again
    When I click 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select '<FilterOption>'
    Then only the rows containing the selected data are shown
    And only the data objects matching the selection are shown in the chart

    Examples:
      | FilterOption    |
      | specific data   |
      | Top 10          |

  Scenario Outline: Filter data without chart
    Given I input a list of numbers in a column with a label in the first cell
    And I select the entire data range
    When I click 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell
    When I click the icon button and select '<FilterOption>'
    Then only the rows containing the selected data are shown

    Examples:
      | FilterOption    |
      | specific data   |
      | Top 10          |
