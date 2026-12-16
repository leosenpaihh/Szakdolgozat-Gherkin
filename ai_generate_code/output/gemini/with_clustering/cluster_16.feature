# Cluster: 16
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 16
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-313_CoreFunctionFilter-Hide_Filter_Controls.html
Feature: Core Function Filter - Hide Filter Controls

  Background:
    Given a new spreadsheet document is created

  Scenario: Verify hiding and showing auto filter controls
    Given a list of numbers is input in a column with a label in the first cell
    And all cells in the range are selected
    When I click the menu "Data -> Filter -> Auto Filter"
    Then a small icon button is added at the top right corner of the first cell
    When I click the menu "Data -> Filter -> Hide Auto Filter"
    Then the small icon button is hidden
    When I click the menu "Data -> Filter -> Auto Filter"
    Then the small icon button is shown again

