# Cluster: 190
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 190
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-322_CoreFunctionFilter-Standard_Filterwith_chart.html
Feature: Create and filter a spreadsheet document with a chart

  Background:
    Given a list of numbers in a column and a label in the first cell of the data range

  Scenario: Creating a chart and applying a standard filter
    When I select all of the data range
    And I click the menu 'Create -) Chart'
    Then a dialog appears
    And I click 'Finish' button
    Then the chart depending on the data range is created
    When I select the data range
    And I click 'Data -) Filter -) Standard Filter'
    Then the 'Standard Filter' dialog appears
    When I set the filter criteria
    And I click 'OK' button
    Then only the numbers that comply the filter criteria are displayed
    And the chart object is updated too

