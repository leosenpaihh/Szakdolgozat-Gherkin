# Cluster: 129
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-753_CoreFunctionFilter-Auto_Filter-Standard_Filter.html
Feature: Core Function Filter Auto Filter Standard Filter

  Scenario: Apply Standard Filter to a column of numbers
    Given a spreadsheet document
    And a list of numbers in a column with a label in the first cell of the data range
    When I select all of the data
    And I click the menu "Data -) Filter -) Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select "Standard Filter" in the popped list box
    Then the "Standard Filter" dialog pops up
    When I set the filtering options and click the OK button
    Then the data should be arrayed as customized sort

# Source: AOOTest-312_CoreFunctionFilter-Auto_Filter-user-defined_datawith_chart.html
Feature: Core Function Filter Auto Filter

  Scenario: Create a spreadsheet document with user-defined data and chart
    Given I have a spreadsheet document
    And I input a list of numbers in a column and a label in the first cell of the data range
    When I select all of the data range
    And I select main menu "Insert - Chart"
    Then a chart is created successfully
    When I select all the data range again
    And I click the menu "Data - Filter - Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specific data in the popped list box
    Then only the row with the specific data is shown
    And only the specific data object in the chart is shown

# Source: AOOTest-311_CoreFunctionFilter-Auto_Filter-Top_10with_chart.html
Feature: Auto Filter Top 10 with chart

  Scenario: Apply Top 10 Auto Filter to a dataset with a chart
    Given a spreadsheet document is created
    And a list of at least 20 numbers is input in a column with a label in the first cell
    When all numbers and the label are selected
    And the user selects "Insert - Chart"
    Then the chart is created successfully
    When all data in the range is selected again
    And the user selects "Data - Filter - Auto Filter"
    Then a small icon button is added at the top right corner of the first cell
    When the user clicks the icon button and selects "Top 10"
    Then only the top 10 numbers are displayed
    And only the top 10 data objects are displayed in the chart

# Source: AOOTest-755_CoreFunctionFilter-Auto_Filter-user-defined_data.html
Feature: Auto Filter user-defined data

  Scenario: Filter data using Auto Filter
    Given I create a spreadsheet document
    And I input a list of numbers in a column with a label in the first cell
    And I select the entire data range
    When I click the menu "Data -> Filter -> Auto Filter"
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the icon button and select a specific value in the list box
    Then only the row containing that specific data is shown

# Source: AOOTest-754_CoreFunctionFilter-Auto_Filter-Top_10.html
Feature: Core Function Filter Auto Filter Top 10

Scenario: Filter the top 10 numbers from a dataset
Given I have created a spreadsheet document
And I have a list of at least 20 numbers in a column
And I have a label in the first cell of the data range
And I select the entire data range including the label
When I click the menu Data then Filter then Auto Filter
Then a small icon button is added at the top right corner of the first cell
When I click the icon button
And I select Top 10 in the popped list box
Then only the numbers in the top 10 are displayed

