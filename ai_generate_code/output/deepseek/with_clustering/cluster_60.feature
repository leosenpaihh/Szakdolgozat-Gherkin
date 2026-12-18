# Cluster: 60
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Wall Area Tab via Context Menu

  Background:
    Given a new Text Document is created
    And a 2D chart is created via Insert - Object - Chart
    And the Chart Wall dialog is opened by double-clicking on the chart

  Scenario: Apply fill color and confirm with OK
    When a color is selected from the Fill combo box and confirmed with OK
    Then the selected color is applied to the chart background

  Scenario: Cancel fill color selection
    When a color is selected from the Fill combo box and cancelled with Cancel
    Then the selected color is NOT applied to the chart background

  Scenario Outline: Fill type selection and undo/redo behavior
    When "<fillType>" is selected from the Fill combo box
    And an item is selected from the available "<fillType>" options
    Then the selected "<fillType>" is refreshed correctly
    When undo and redo are triggered from the Edit menu
    Then undo and redo work correctly

    Examples:
      | fillType |
      | Gradient |
      | Hatching |
      | Bitmap   |

  Scenario: Gradient options and automatic checkbox
    When Gradient is selected from the Fill combo box
    Then the available options are listed and the Automatic checkbox is checked

  Scenario: Hatching background color change
    When Hatching is selected from the Fill combo box and an item is chosen
    And the hatching background color is changed
    Then the changes are refreshed correctly

  Scenario: Bitmap reset to initial
    When Bitmap is selected from the Fill combo box and properties are changed
    And the reset button is pressed
    Then the bitmap is restored to its initial state