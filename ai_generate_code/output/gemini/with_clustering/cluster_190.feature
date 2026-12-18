# Cluster: 190
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 190
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-322_CoreFunctionFilter-Standard_Filterwith_chart.html
Feature: Core Function Filter - Standard Filter with Chart

  Scenario: Create a standard filter with a chart in a spreadsheet
    Given a spreadsheet document
    And a list of numbers in a column with a label in the first cell
    When the user selects the data range
    And the user clicks the menu "Create - Chart"
    And the user clicks the "Finish" button
    Then a chart depending on the data range is created
    When the user selects the data range
    And the user clicks the menu "Data - Filter - Standard Filter"
    Then the "Standard Filter" dialog appears
    When the user sets the filter criteria
    And the user clicks the "OK" button
    Then only the numbers that comply with the filter criteria are displayed
    And the chart object is updated

