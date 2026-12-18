# Cluster: 139
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 139
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-372_Data-Subtotals_Restore_Defaults.html
Feature: Data Subtotals Restore Defaults

  Scenario: Restore default settings in the Subtotal dialog
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals
    When the cell range to calculate subtotals for is selected
    And 'Data - Subtotals' is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When the setting is changed by changing the selection or input value or checking or unchecking the check box
    And the 'Restore Defaults' button is clicked
    Then the setting is restored to the initial status before modification
    When the '2nd Group' tab page is selected
    And the setting is changed
    And the 'Restore Defaults' button is clicked
    Then the setting is restored to the initial status before modification
    When the '3rd Group' tab page is selected
    And the setting is changed
    And the 'Restore Defaults' button is clicked
    Then the setting is restored to the initial status before modification
    When the 'Options' tab page is selected
    And the setting is changed
    And the 'Restore Defaults' button is clicked
    Then the setting is restored to the initial status before modification

