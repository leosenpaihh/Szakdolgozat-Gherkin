# Cluster: 139
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 139
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-372_Data-Subtotals_Restore_Defaults.html
Feature: Subtotals Restore Defaults

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data for Subtotals

  Scenario Outline: Restore defaults for Subtotal tabs
    Given I select the cell range for subtotals
    When I click "Data" then "Subtotals"
    Then the "Subtotal" dialog appears with the "1st Group" tab selected
    And the "Group by" combo box defaults to the first column label
    When I change the setting in the "<tab_name>" tab
    And I click the "Restore Defaults" button
    Then the settings in the "<tab_name>" tab are restored to their initial status

    Examples:
      | tab_name  |
      | 1st Group |
      | 2nd Group |
      | 3rd Group |
      | Options   |

