# Csoport: 129
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
# Teszt: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
# Teszt: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
# Teszt: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
# Teszt: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html

Feature: Core Function Filter Auto Filter

  Background:
    Given Create a spreadsheet document.

  Scenario: AOOTest-753 Standard Filter
    Given Input a list of numbers in a column and a label in the first cell of the data range
    And select all of them
    When Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select 'Standard Filter' in the popped list box
    Then Pop up 'Standard Filter' dialog
    When Set the Filtering options then click OK button
    Then Data should be arrayed as customize sort

  Scenario: AOOTest-312 User-defined data with chart
    Given Input a list of numbers in a column and a label in the first cell of the data range
    And select all of them
    When Select main menu 'Insert -> Chart'
    Then Chart is Created successfully
    When Select all data range again
    And Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select a specifical data in the popped list box
    Then Only row that specifical data in it is shown and only specifical data object in chart is shown

  Scenario: AOOTest-311 Top 10 with chart
    Given Input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range
    And select all of them
    When Select 'Insert -> Chart'
    Then Chart is Created successfully
    When Select all data range again
    And Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select 'Top 10' in the popped list box
    Then Only the numbers in top 10 are displayed and only Data objects in top 10 are displayed in chart

  Scenario: AOOTest-755 User-defined data
    Given Input a list of numbers in a column and a label in the first cell of the data range
    And select all of them
    When Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select a specifical data in the popped list box
    Then Only row that specifical data in it is shown

  Scenario: AOOTest-754 Top 10
    Given Input a list of numbers (at least 20 numbers) in a column and a label in the first cell of the data range
    And select all of them
    When Click the menu 'Data -> Filter -> Auto Filter'
    Then A small icon button is added at the top right corner of the first cell of the list
    When Click the icon button and select 'Top 10' in the popped list box
    Then Only the numbers in top 10 are displayed
