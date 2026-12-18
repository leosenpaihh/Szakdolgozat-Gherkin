# Cluster: 129
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
Feature: Auto Filter in Spreadsheet Document

  Background:
    Given a spreadsheet document is created

  Scenario: Applying standard filter to a list of numbers
    Given I input a list of numbers in a column and a label in the first cell of the data range
    When I select all of them
    And I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select 'Standard Filter' in the popped list box
    Then a 'Standard Filter' dialog pops up
    When I set the filtering options and click the OK button
    Then the data should be arrayed as a customized sort

# Source: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
Feature: Create a spreadsheet document with auto filtering and chart

  Background:
    Given I have a spreadsheet document

  Scenario: Auto filter user-defined data with a chart
    Given I input a list of numbers in a column and a label in the first cell of the data range
    When I select all of them
    And I select main menu "Insert -) Chart"
    Then the chart is created successfully
    When I select all data range again
    And I click the menu "Data -) Filter -) Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specific data in the popped list box
    Then only the row that contains the specific data is shown
    And only the specific data object in the chart is shown

# Source: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
Feature: Auto Filter Top 10 with Chart

  Background:
    Given a spreadsheet document

  Scenario: Create a chart with top 10 filter
    Given I input a list of at least 20 numbers in a column 
    And I label the first cell of the data range
    When I select all of the data
    And I select 'Insert -) Chart'
    Then the chart is created successfully
    When I select all data range again
    And I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select 'Top 10' in the popped list box
    Then only the numbers in top 10 are displayed
    And only data objects in top 10 are displayed in the chart

# Source: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
Feature: Auto Filter in Spreadsheet Document

  Background:
    Given a user has created a spreadsheet document

  Scenario: Using Auto Filter on user-defined data
    Given the user inputs a list of numbers in a column and a label in the first cell of the data range
    When the user selects all of them
    And clicks the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects a specific data in the popped list box
    Then only the rows containing the specific data are shown

# Source: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html
Feature: Auto Filter Functionality in Spreadsheet

  Background:
    Given a spreadsheet document is created

  Scenario: Apply Auto Filter to display Top 10 numbers
    Given a list of at least 20 numbers is input in a column with a label in the first cell
    When the user selects all the numbers
    And the user clicks the menu "Data -) Filter -) Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When the user clicks the icon button and selects "Top 10" in the popped list box
    Then only the numbers in the top 10 are displayed

