# Cluster: 194
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 194
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-756_CoreFunctionFilter-Instant_Filter_ERRORDIALOG.html
Feature: Auto Filter in spreadsheet

  Scenario: Verify error dialog when applying Auto Filter to empty range
    Given I have created a new spreadsheet document
    And I have selected a range that contains no data
    When I select the menu "Data - Filter - Auto Filter"
    Then an error message box "AutoFilter not possible" should pop up
    And the menu "Data - Filter - Auto Filter" should not be toggled

