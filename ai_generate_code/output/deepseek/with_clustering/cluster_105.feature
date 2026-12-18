# Cluster: 105
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 105
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-374_Data-Subtotals_UIOptionsDefault_Status.html
Feature: Data Subtotals UI Options Default Status

  Scenario: Verify default UI options in the Subtotals dialog
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When the data range is selected
    And 'Data -) Subtotals' is selected
    Then the 'Subtotals' dialog appears
    When the user shifts to the tab page 'Options'
    Then only the check box 'Pre-sort area according to groups' is checked under Groups
    And others are unchecked under Groups
    And the radio button 'Ascending' is checked as default under Sort
    And the check boxes 'Include formats' and 'Custom sort order' are unchecked
    And the drop-down list is disabled

