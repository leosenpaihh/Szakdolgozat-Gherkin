# Csoport: 129
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Auto Filter Functionality in Spreadsheet

  Background: 
    Given a spreadsheet document is created

  Scenario Outline: Apply Auto Filter to Data
    Given input a list of numbers in a column and a label in the first cell of the data range
    And select all of them
    When click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When click the icon button and select "<filter_option>" in the popped list box
    Then <expected_result>

  Examples:
    | filter_option        | expected_result                                                   |
    | Standard Filter      | Pop up 'Standard Filter' dialog                                   |
    | user-defined data    | Only row that specifical data in it is shown                     |
    | Top 10               | Only the numbers in top 10 are displayed                         |
  
  Scenario: Auto Filter with Chart
    Given input a list of numbers in a column and a label in the first cell of the data range
    And select all of them
    When select 'Insert -) Chart'
    Then chart is created successfully
    When select all data range again
    When click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When click the icon button and select "<filter_option>" in the popped list box
    Then <expected_result>

  Examples:
    | filter_option        | expected_result                                                   |
    | user-defined data    | Only row that specifical data in it is shown                     |
    | Top 10               | Only Data objects in top 10 are displayed in chart              |
