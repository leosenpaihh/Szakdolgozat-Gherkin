# Cluster: 129
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
Feature: Auto Filter Standard Filter

  Scenario: Apply standard filter to a list of numbers
    Given a spreadsheet document is created
    When the user inputs a list of numbers in a column and a label in the first cell of the data range
    And the user selects all of them
    And the user clicks the menu "Data -) Filter -) Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects "Standard Filter" in the popped list box
    Then the "Standard Filter" dialog is popped up
    When the user sets the Filtering options and clicks the OK button
    Then the data should be arrayed as customize sort

# Source: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
Feature: Auto Filter user-defined data with chart

  Background:
    Given a spreadsheet document is created

  Scenario: Filter user-defined data in a column with a chart
    Given a list of numbers is input in a column and a label is in the first cell of the data range
    And all of the data range is selected
    When the main menu "Insert -> Chart" is selected
    Then Chart is Created successfully
    When all data range is selected again
    And the menu "Data -> Filter -> Auto Filter" is clicked
    Then A small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and a specifical data is selected in the popped list box
    Then Only row that specifical data in it is shown and only specifical data object in chart is shown

# Source: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
Feature: Core Function Filter Auto Filter Top 10 with chart

Scenario: Filter top 10 values and verify chart updates
  Given a spreadsheet document is created
  When I input a list of numbers with at least 20 numbers in a column and a label in the first cell of the data range
  And I select all of them
  And I select 'Insert -) Chart'
  Then the chart is created successfully
  When I select all data range again
  And I click the menu 'Data -) Filter -) Auto Filter'
  Then a small icon button is added at the top right corner of the first cell of the list
  When I click the icon button and select 'Top 10' in the popped list box
  Then only the numbers in top 10 are displayed
  And only Data objects in top 10 are displayed in chart

# Source: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
Feature: Auto Filter

Scenario: Auto Filter with user-defined data
  Given a spreadsheet document is created
  When I input a list of numbers in a column and a label in the first cell of the data range, then select all of them
  And I click the menu 'Data -) Filter -) Auto Filter'
  Then a small icon button is added at the top right corner of the first cell of the list
  When I click the icon button and select a specifical data in the popped list box
  Then only row that specifical data in it is shown

# Source: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html
Feature: Core Function Filter Auto Filter Top 10

Scenario: Apply Top 10 auto filter to a list of numbers
  Given a spreadsheet document is created
  And a list of at least 20 numbers is entered in a column
  And a label is entered in the first cell of the data range
  When all cells in the data range are selected
  And the menu "Data -) Filter -) Auto Filter" is clicked
  Then a small icon button is added at the top right corner of the first cell of the list
  When the icon button is clicked
  And "Top 10" is selected in the popped list box
  Then only the numbers in the top 10 are displayed

