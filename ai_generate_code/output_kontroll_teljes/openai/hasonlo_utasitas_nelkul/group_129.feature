# Csoport: 129
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Auto Filter Functionality in Spreadsheet

  Background:
    Given a user creates a spreadsheet document

  Scenario: Standard Filter
    Given input a list of numbers in a column and a label in the first cell of the data range
    When the user selects all of them
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects 'Standard Filter' in the popped list box
    Then the 'Standard Filter' dialog pops up
    When the user sets the filtering options and clicks the OK button
    Then the data should be arrayed as customized sort

  Scenario: User-defined Data with Chart
    Given input a list of numbers in a column and a label in the first cell of the data range
    When the user selects all of them
    And selects the main menu 'Insert -) Chart'
    Then the chart is created successfully
    When the user selects all data range again
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects a specific data in the popped list box
    Then only the row that contains specific data is shown and only the specific data object in the chart is shown

  Scenario: Top 10 with Chart
    Given input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range
    When the user selects all of them
    And selects 'Insert -) Chart'
    Then the chart is created successfully
    When the user selects all data range again
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects 'Top 10' in the popped list box
    Then only the numbers in the top 10 are displayed and only data objects in the top 10 are displayed in the chart

  Scenario: User-defined Data
    Given input a list of numbers in a column and a label in the first cell of the data range
    When the user selects all of them
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects a specific data in the popped list box
    Then only the row that contains specific data is shown

  Scenario: Top 10
    Given input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range
    When the user selects all of them
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects 'Top 10' in the popped list box
    Then only the numbers in the top 10 are displayed
