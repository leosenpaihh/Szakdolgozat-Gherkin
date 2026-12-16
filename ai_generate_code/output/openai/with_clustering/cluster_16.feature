# Cluster: 16
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 16
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-313_CoreFunctionFilter-Hide_Filter_Controls.html
Feature: Core Function Filter Hide Filter Controls

  Background:
    Given a spreadsheet document is created

  Scenario: Hide and show Auto Filter controls
    Given input a list of numbers in a column and a label in the first cell of the data range
    When I select all of them
    And I click the menu 'Data -) Filter -) Auto Filter'
    Then a small icon button is added at the top right corner of the first cell of the list
    When I click the menu 'Data -) Filter -) Hide Auto Filter'
    Then the small icon button is hidden
    When I repeat the step to show the Auto Filter again
    Then the small icon is shown again

