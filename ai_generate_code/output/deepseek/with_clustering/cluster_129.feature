# Cluster: 129
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Auto Filter functionality

  Background:
    Given a spreadsheet document is created

  Scenario: Standard Filter from Auto Filter
    Given a list of numbers in a column and a label in the first cell of the data range
    And all of them are selected
    When the menu "Data -> Filter -> Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and "Standard Filter" is selected in the popped list box
    Then the "Standard Filter" dialog pops up
    When the filtering options are set and the OK button is clicked
    Then the data is arrayed as customized sort

  Scenario: Auto Filter with user-defined data and chart
    Given a list of numbers in a column and a label in the first cell of the data range
    And all of them are selected
    When the menu "Insert -> Chart" is selected
    Then the chart is created successfully
    When all data range is selected again
    And the menu "Data -> Filter -> Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and a specific data is selected in the popped list box
    Then only the row containing that specific data is shown
    And only the specific data object in the chart is shown

  Scenario: Auto Filter Top 10 with chart
    Given a list of at least 20 numbers in a column and a label in the first cell of the data range
    And all of them are selected
    When the menu "Insert -> Chart" is selected
    Then the chart is created successfully
    When all data range is selected again
    And the menu "Data -> Filter -> Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and "Top 10" is selected in the popped list box
    Then only the numbers in the top 10 are displayed
    And only the data objects in the top 10 are displayed in the chart

  Scenario: Auto Filter with user-defined data
    Given a list of numbers in a column and a label in the first cell of the data range
    And all of them are selected
    When the menu "Data -> Filter -> Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and a specific data is selected in the popped list box
    Then only the row containing that specific data is shown

  Scenario: Auto Filter Top 10
    Given a list of at least 20 numbers in a column and a label in the first cell of the data range
    And all of them are selected
    When the menu "Data -> Filter -> Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the icon button is clicked and "Top 10" is selected in the popped list box
    Then only the numbers in the top 10 are displayed