# Cluster: 135
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 135
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-645_Writer_Chart_ScaleText.html
Feature: Scale Text in Writer Chart

  Scenario: Verify Scale Text functionality in Writer Chart
    Given a new text document is created
    And a chart is created in the document
    When I check the Scale Text button status in the toolbar
    Then the Scale Text item is un-checked
    When I toggle the Scale Text item
    And I drag the bottom-right snap point of the chart to make it twice as big
    Then all text content including axis parameters, title, trend line formula, and legend are resized synchronized with the chart
    When I check the Scale Text button status in the toolbar
    Then the Scale Text item is checked
    When I toggle the Scale Text item
    And I drag the bottom-right snap point of the chart to make it twice as big
    Then all text content including axis parameters, title, trend line formula, and legend are not resized
    When I undo twice
    And I drag the bottom-right snap point of the chart to make it twice as big
    Then all text content including axis parameters, title, trend line formula, and legend are resized synchronized with the chart
    When I check the Scale Text button status in the toolbar
    Then the Scale Text item is checked
    When I toggle the Scale Text item
    And I undo once and redo once
    And I drag the bottom-right snap point of the chart to make it twice as big
    Then all text content including axis parameters, title, trend line formula, and legend are not resized
    When I check the Scale Text button status in the toolbar
    Then the Scale Text item is un-checked

