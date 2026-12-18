# Cluster: 139
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 139
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-372_Data-Subtotals_Restore_Defaults.html
Feature: Restore Defaults in Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data for Subtotals is inserted

  Scenario: Restore defaults in Subtotals dialog
    Given the cell range to calculate subtotals is selected
    When the "Data" option is clicked and "Subtotals" is selected
    Then the "Subtotal" dialog appears
    And the current tab page is "1st Group"
    And the combo box "Group by" uses the first column label as its default value
    When the setting is changed
    And the button "Restore Defaults" is clicked
    Then the setting is restored to the initial status before modification

    When the "2nd Group" tab page is selected
    Then the setting is restored to the initial status before modification

    When the "3rd Group" tab page is selected
    Then the setting is restored to the initial status before modification

    When the "Options" tab page is selected
    Then the setting is restored to the initial status before modification

