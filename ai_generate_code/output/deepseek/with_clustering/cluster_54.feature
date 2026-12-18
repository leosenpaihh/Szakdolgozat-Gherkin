# Cluster: 54
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Spreadsheet Sheet Management

  Background:
    Given a new Spreadsheet document is created successfully

  Scenario: Rename a sheet and verify persistence
    When a sheet is selected and renamed
    Then the sheet name is renamed successfully
    When the document is saved
    Then the document saves successfully
    When the saved document is reopened
    Then the document opens successfully
    And the sheet name matches the renamed name

  Scenario: Remove a sheet from a spreadsheet document
    When a sheet is selected and renamed
    Then the sheet name is renamed successfully
    When the document is saved
    Then the document saves successfully
    When the saved document is reopened
    Then the document opens successfully
    And the sheet name matches the renamed name
    When the sheet is removed
    Then the sheet is removed successfully