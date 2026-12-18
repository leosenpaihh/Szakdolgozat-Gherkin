# Cluster: 88
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Writer 2D Chart Chart Wall Borders Tab via Context Menu

  Background:
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert - Object - Chart
    And the Chart Wall dialogue is opened by double clicking on the chart
    And the Borders tab is selected

  Scenario Outline: Modify border style, color, width, and transparency with OK
    When I select style "<style>" from the styles drop down combo box
    Then the style should change according to the choice in the blank area of the dialogue
    When I select color "<color>" from the color drop down combo box
    Then the border color should change according to the choice
    When I set the width to "<width>" using the up/down arrow
    Then the border width should change accordingly
    When I set the transparency to "<transparency>"
    Then the border should become increasingly vague as the value increases and disappear at 100%
    When I repeat the style, color, width, and transparency steps several times
    And I click OK from the dialogue
    Then all selected styles should apply to the chart successfully
    When I click undo and redo from the edit menu
    Then undo and redo should work correctly
    Examples:
      | style | color | width | transparency |
      | Solid | Red   | 2     | 0%           |
      | Dashed| Blue  | 4     | 35%          |
      | Dotted| Green | 6     | 50%          |
      | Solid | Black | 8     | 75%          |
      | Solid | Red   | 2     | 100%         |

  Scenario Outline: Modify border style, color, width, and transparency with Cancel
    When I select style "<style>" from the styles drop down combo box
    Then the style should change according to the choice in the blank area of the dialogue
    When I select color "<color>" from the color drop down combo box
    Then the border color should change according to the choice
    When I set the width to "<width>" using the up/down arrow
    Then the border width should change accordingly
    When I set the transparency to "<transparency>"
    Then the border should become increasingly vague as the value increases and disappear at 100%
    When I repeat the style, color, width, and transparency steps several times
    And I click CANCEL from the dialogue
    Then all selected styles should NOT apply to the chart
    When I click undo and redo from the edit menu
    Then undo and redo should work correctly
    Examples:
      | style | color | width | transparency |
      | Solid | Red   | 2     | 0%           |
      | Dashed| Blue  | 4     | 35%          |
      | Dotted| Green | 6     | 50%          |
      | Solid | Black | 8     | 75%          |
      | Solid | Red   | 2     | 100%         |