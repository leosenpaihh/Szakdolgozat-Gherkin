# Cluster: 168
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 168
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-398_Help--Button--SC--Dialog--Validity_00028.html
Feature: Help Button Validity in Dialog

  Background:
    Given the application is started successfully
    And a new Spreadsheet Document is created

  Scenario: Verify Help button functionality in the "Validity" dialog
    When I click the menu "Data" then click "Validity"
    Then the "Validity" dialog should pop up

    When I click the "Criteria" tab then click the "Help" button
    Then the help for "Criteria" should open

    When I click the "Input Help" tab then click the "Help" button
    Then the help for "Input Help" should open

    When I click the "Error Alert" tab then click the "Help" button
    Then the help for "Error Alert" should open

