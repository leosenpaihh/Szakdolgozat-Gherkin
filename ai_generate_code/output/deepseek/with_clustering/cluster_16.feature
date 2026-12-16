# Cluster: 16
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 16
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-313_CoreFunctionFilter-Hide_Filter_Controls.html
Feature: AutoFilter Hide Auto Filter functionality

  Scenario: Hide and restore the AutoFilter controls
    Given a spreadsheet document is created
    And a list of numbers is entered in a column with a label in the first cell of the data range
    And all of them are selected
    When the menu "Data -) Filter -) Auto Filter" is clicked
    Then a small icon button is added at the top right corner of the first cell of the list
    When the menu "Data -) Filter -) Hide Auto Filter" is clicked
    Then the small icon button is hidden
    When the menu "Data -) Filter -) Auto Filter" is clicked again
    Then the small icon is shown again

