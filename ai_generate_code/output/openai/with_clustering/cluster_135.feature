# Cluster: 135
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 135
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-645_Writer_Chart_ScaleText.html
Feature: Chart Scale Text Functionality

  Background:
    Given a new text document is created
    And a chart of any type is created in the document

  Scenario: Verify Scale Text functionality
    Given the Scale Text button's status in the toolbar is un-checked
    When I toggle the Scale Text item
    And I drag the bottom-right snap point of the chart to make it twice bigger
    Then all the text context in the chart, including 'axis para', 'Title', 'Formula of trend line', and 'Legend' is resized synchronized with the resize of the chart
    When I repeat the last step
    Then the Scale Text button's status in the toolbar is checked
    When I repeat the last step
    Then all the text context in the chart, including 'axis para', 'Title', 'Formula of trend line', and 'Legend' should not be resized
    When I undo twice
    And I repeat the last step
    Then all the text context in the chart, including 'axis para', 'Title', 'Formula of trend line', and 'Legend' is resized synchronized with the resize of the chart
    When I repeat the Scale Text button's status check
    And I repeat the last step
    When I undo once and redo once
    Then all the text context in the chart, including 'axis para', 'Title', 'Formula of trend line', and 'Legend' should not be resized
    When I repeat the Scale Text button's status check
    Then manual importance is acknowledged

