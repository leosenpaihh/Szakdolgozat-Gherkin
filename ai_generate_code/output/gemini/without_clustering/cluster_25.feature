# Cluster: 25
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
Feature: Chart Wall Transparency Settings Cancellation

Background:
Given a new text document is created
And a 2D chart is inserted into the document

Scenario Outline: Verify Chart Wall Transparency settings with cancellation
Given the chart wall dialogue is open
And the area fill type is set to <fill_type>
When the transparency mode is set to <transparency_type>
And the transparency values are modified
And the chart wall dialogue is cancelled
Then no changes should be applied to the chart
And undo and redo operations should function correctly

Examples:
| fill_type | transparency_type |
| Color     | No Transparency   |
| Color     | Transparency      |
| Gradient  | No Transparency   |
| Gradient  | Transparency      |
| Hatching  | No Transparency   |
| Hatching  | Transparency      |
| Bitmap    | No Transparency   |
| Bitmap    | Transparency      |

# Source: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html
Feature: Chart Wall Transparency Settings

  Background:
    Given a new text document is created
    And a 2D chart is inserted into the document

  Scenario Outline: Verify Chart Wall transparency and area settings via context menu
    Given the user double clicks on the chart to open the Chart Wall dialogue
    When the user selects <fill_type> from the Area tab
    And the user goes to the Transparency tab
    And the user selects no transparency
    Then no transparency should be applied to the selected color
    When the user selects transparency and changes its value from 0% to 100%
    Then the color should become increasingly transparent and become blank at 100%
    When the user selects <fill_type> radio button and modifies <properties>
    Then the style should change accordingly
    And all changes should be applied correctly upon clicking OK
    And undo and redo functionality should work correctly

    Examples:
      | fill_type | properties |
      | Color     | color value |
      | Gradient  | CenterX, CenterY, Angle, Border, Start Value, End Value |
      | Hatching  | spacing, angle, line style |
      | Bitmap    | tiling, size, position |

