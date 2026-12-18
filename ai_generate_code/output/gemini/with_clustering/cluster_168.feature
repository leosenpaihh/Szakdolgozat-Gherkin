# Cluster: 168
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 168
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-398_Help--Button--SC--Dialog--Validity_00028.html
Feature: Verify Help button for Validity Dialog

  Background:
    Given the application is started successfully
    And a new Spreadsheet document is created

  Scenario: Verify Help button functionality in Validity Dialog
    When I click the menu "Data" then "Validity"
    Then the "Validity" dialog should pop up
    When I click the "Criteria" tab
    And I click the "Help" button
    Then the help documentation for "Criteria" should open
    When I click the "Input Help" tab
    And I click the "Help" button
    Then the help documentation for "Input Help" should open
    When I click the "Error Alert" tab
    And I click the "Help" button
    Then the help documentation for "Error Alert" should open

