# Cluster: 25
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Writer 2D Chart Chart Wall Transparency Tab via Context Menu

  Background:
    Given a new Text Document is created
    And a 2D chart is inserted via main menu Insert - Object - Chart
    And the chart is double-clicked to open the Chart Wall dialogue
    And the Area tab is opened and a color is selected from the Fill drop down combo box
    And the Transparency tab is opened

  Scenario Outline: Verify transparency options and dialogue button behavior
    When the Transparency mode "<mode>" is selected
    And the transparency value is changed from 0% to 100% using the up/down arrows
    Then the color becomes increasingly transparent as the value increases
    And at 100% the area becomes blank
    When the gradient radio button is selected and type, CenterX, CenterY, Angle, Border, Start Value and End Value are changed
    Then the style changes accordingly
    When the same steps are repeated for Gradient, Hatching and Bitmap
    Then the same behavior is observed for each
    When the "<button>" button of the dialogue is clicked
    Then "<result>"
    When undo/redo is triggered from the edit menu
    Then undo and redo work correctly

    Examples:
      | mode             | button | result                        |
      | no transparency  | CANCEL | no changes are applied        |
      | no transparency  | OK     | all changes are applied correctly |