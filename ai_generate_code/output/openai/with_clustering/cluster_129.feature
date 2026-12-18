# Cluster: 129
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Spreadsheet Document Filtering

  Background:
    Given a spreadsheet document is created

  Scenario Outline: Auto Filter with various data inputs
    Given input a list of numbers <number_count> in a column and a label in the first cell of the data range
    And select all of them
    And click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    And click the icon button and select <filter_option> in the popped list box
    Then <expected_result>

  Examples:
    | number_count | filter_option    | expected_result                                                      |
    | 20           | 'Standard Filter' | pop up 'Standard Filter' dialog                                    |
    | 20           | 'user-defined'    | only row that specifical data in it is shown                     |
    | 20           | 'Top 10'          | only the numbers in top 10 are displayed                          |
    | 20           | 'Top 10'          | only Data objects in top 10 are displayed in chart                |
    | 20           | 'user-defined'    | only specifical data object in chart is shown                     |
    | 20           | 'Top 10'          | only the numbers in top 10 are displayed                          |
    | 20           | 'user-defined'    | only row that specifical data in it is shown                     |