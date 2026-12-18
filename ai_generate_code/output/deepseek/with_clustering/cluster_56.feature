# Cluster: 56
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: UI wording in context menu when right-clicking a chart

  Scenario: Right-click a chart in SC
    Given I have created a new SC
    And I have input a chart
    And the chart is not in edit mode
    When I right-click the selected chart
    Then the UI wording in the context menu should be displayed correctly

  Scenario: Right-click a chart in SW
    Given I have created a new SW
    And I have input a chart
    And the chart is not in edit mode
    When I right-click the selected chart
    Then the UI wording in the context menu should be displayed correctly