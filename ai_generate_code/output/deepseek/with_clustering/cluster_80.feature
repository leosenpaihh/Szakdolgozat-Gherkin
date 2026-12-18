# Cluster: 80
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Create and verify pie charts with custom settings in spreadsheet documents

  Scenario Outline: Create a pie chart with custom settings, verify settings and display, and save the document
    Given a new spreadsheet document is created and data is entered successfully
    When a pie chart is inserted with custom settings
    Then the chart is inserted successfully
    And the settings and chart display are all correct
    When the document is saved and reloaded
    Then the document saves and reloads successfully
    And the settings and chart display remain all correct after reload

    Examples:
      | testCaseId |
      | AOOTest-809 |
      | AOOTest-1569 |