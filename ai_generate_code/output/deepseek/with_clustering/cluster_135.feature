# Cluster: 135
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 135
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-645_Writer_Chart_ScaleText.html
Feature: Writer Chart Scale Text

  Scenario: Verify Scale Text toggle behavior when resizing a chart
    Given New a Text Document;
    And Create a chart with any type in the new created document;
    When Check Scale Text button's status in toolbar
    Then There is a toggle item 'Scale Text', and it is un-checked;
    When Toggle the item 'Scale Text'
    And Drag the bottom-right snap point of the chart and make the charter twice bigger
    Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' resized synchronized with the resize of chart;
    When Check Scale Text button's status in toolbar
    Then There is a toggle item 'Scale Text', and it is checked;
    When Toggle the item 'Scale Text'
    And Drag the bottom-right snap point of the chart and make the charter twice bigger
    Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' should not be resized;
    When undo twice;
    And Drag the bottom-right snap point of the chart and make the charter twice bigger
    Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' resized synchronized with the resize of chart;
    When Check Scale Text button's status in toolbar
    Then There is a toggle item 'Scale Text', and it is checked;
    When Toggle the item 'Scale Text'
    And Undo once and redo once;
    And Drag the bottom-right snap point of the chart and make the charter twice bigger
    Then All the text context in side the chart including 'axis para', 'Title', 'Formula of trend line' and 'Legend' should not be resized;
    When Check Scale Text button's status in toolbar
    Then There is a toggle item 'Scale Text', and it is un-checked;
    And Manual
    And Importance:

