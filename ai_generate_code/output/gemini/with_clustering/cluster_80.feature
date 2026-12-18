# Cluster: 80
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Create and verify pie charts with custom settings

  Scenario Outline: Create a pie chart with custom settings and verify persistence
    Given a new spreadsheet document with input data
    When I insert a pie chart with custom settings
    Then the chart settings and display should be correct
    And I save and reload the document
    Then the chart settings and display should remain correct

    Examples:
      | Test Case ID |
      | AOOTest-809  |
      | AOOTest-1569 |