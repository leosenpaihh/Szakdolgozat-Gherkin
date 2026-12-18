# Cluster: 194
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 194
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-756_CoreFunctionFilter-Instant_Filter_ERRORDIALOG.html
Feature: AutoFilter functionality in spreadsheet document

  Background:
    Given I create a spreadsheet document

  Scenario: Attempting to apply AutoFilter on an empty data range
    Given I select a data range that has no data in it
    When I click the menu 'Data -> Filter -> Auto Filter'
    Then an error message box should pop up with the message 'AutoFilter not possible'
    And the menu 'Data -> Filter -> Auto Filter' should not have a toggle

