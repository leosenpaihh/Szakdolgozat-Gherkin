# Cluster: 169
# AI: OPENAI
# Tesztesetek száma: 2

Feature: AutoFit Functionality in Tables

  Background:
    Given I have a new text document

  Scenario Outline: Adjusting row height
    When I create a table and input some data with different string lengths
    And I change row height by selecting the menu Table-)AutoFit-)Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And I can undo or redo the action
    And I change some row heights and select them
    When I select the menu Table-)AutoFit-)Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario Outline: Adjusting column width
    When I create a table and input some data with different string lengths
    And I change column width by selecting the menu Table-)AutoFit-)Optimal Column Width
    Then the column width is adjusted to match the contents of the cell
    And I can undo or redo the action
    And I change some column widths and select them
    When I select the menu Table-)AutoFit-)Distribute Columns Evenly
    Then the width of the selected columns is adjusted to match the width of the widest column in the selection
    And the total width of the table does not exceed the width of the page

  Examples:
    | Test Case ID       |
    | AOOTest-684        |
    | AOOTest-682        |