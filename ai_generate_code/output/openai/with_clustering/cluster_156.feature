# Cluster: 156
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 156
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-621_AutoText_-_Add_Remove_the_special_path.html
Feature: Auto Text Management

  Background:
    Given the special path is "%InstallPath%\\Basis\\share\\autotext\\en-US"

  Scenario: Add and Remove a special path in Auto Text
    Given I create a new Text Document
    When I select the menu Edit -> Auto Text
    Then the Auto Text dialog pops up
    When I click the Path button
    Then the Select Paths dialog pops up
    When I click the Add button and select the special path
    And I click OK
    Then the special path is added to the list
    When I click OK
    Then the Select Paths dialog is closed
    When I click the Path button
    Then the Select Paths dialog pops up
    When I delete the special path
    And I click OK
    Then the Select Paths dialog is closed
    When I reopen the Select Paths dialog
    Then the special path is deleted

