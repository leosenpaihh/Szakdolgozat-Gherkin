# Cluster: 88
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Wall Border Customization

  Background:
    Given a new text document is created
    When the user goes to the main menu and selects Insert -> Object -> Chart to create a 2D chart
    And the user double clicks on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Applying border styles to the chart
    Given the Chart Wall dialogue appears
    When the user selects a style from the styles drop down combo box
    Then the style should change in the dialogue
    When the user selects a color from the color drop down combo box
    Then the border color should change according to the choice
    When the user adjusts the width using the up/down arrow in the width drop down combo box
    Then the width of the border should adjust accordingly
    When the user sets a transparency value to <transparency>
    Then the border should disappear with 100% and become increasingly vague as the value increases
    And the user repeats the style selection, color selection, width adjustment, and transparency setting
    When the user clicks the OK button in the dialogue
    Then all selected styles should apply to the chart successfully
    And the user clicks undo and redo from the edit menu
    Then undo and redo should work correctly

  Examples:
    | transparency |
    | 0%           |
    | 35%          |
    | 50%          |
    | 75%          |
    | 100%         |

  Scenario: Canceling border style changes
    Given the Chart Wall dialogue appears
    When the user selects a style from the styles drop down combo box
    Then the style should change in the dialogue
    When the user selects a color from the color drop down combo box
    Then the border color should change according to the choice
    When the user adjusts the width using the up/down arrow in the width drop down combo box
    Then the width of the border should adjust accordingly
    When the user sets a transparency value to <transparency>
    Then the border should disappear with 100% and become increasingly vague as the value increases
    And the user repeats the style selection, color selection, width adjustment, and transparency setting
    When the user clicks the CANCEL button in the dialogue
    Then all selected styles should NOT apply to the chart
    And the user clicks undo and redo from the edit menu
    Then undo and redo should work correctly

  Examples:
    | transparency |
    | 0%           |
    | 35%          |
    | 50%          |
    | 75%          |
    | 100%         |