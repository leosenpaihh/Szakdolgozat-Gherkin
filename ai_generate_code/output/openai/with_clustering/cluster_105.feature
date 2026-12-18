# Cluster: 105
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 105
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-374_Data-Subtotals_UIOptionsDefault_Status.html
Feature: Subtotals UI Options Default Status

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data for Subtotals:
      | Level | Code | No | Team Name |
      | 20    | 4    | B  | Elle      |
      | 10    | 1    | A  | Joker     |
      | 10    | 3    | B  | Kevin     |

  Scenario: Verify default status in Subtotals dialog
    When I select the data range
    And I select 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    When I shift to the tab page 'Options'
    Then I verify the default status under Groups
    And only the check box 'Pre-sort area according to groups' is checked
    And all other check boxes are unchecked
    When I verify the default status under Sort
    Then the radio button 'Ascending' is checked as default
    When I verify other check boxes 'Include formats' and 'Custom sort order'
    Then they are unchecked
    And the drop-down list is disabled

