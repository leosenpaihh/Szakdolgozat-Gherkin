# Cluster: 60
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Writer 2D Chart Wall Area Tab Functionality

Background:
Given a new Text Document
And a 2D chart is created via Insert Object Chart
And the Chart Wall dialogue is triggered by double clicking the chart

Scenario Outline: Manage chart wall area properties and verification
When I select <fill_type> and <action_type> in the Chart Wall dialogue
Then the <expected_result>
And undo and redo works correctly

Examples:
| fill_type | action_type | expected_result |
| Color | OK | selected color is applied to the chart background |
| Color | Cancel | selected color is not applied to the chart background |
| Gradient | OK | gradient options are listed and Automatic is checked |
| Gradient | Cancel | gradient options are listed and Automatic is checked |
| Hatching | OK | selected hatching is refreshed |
| Hatching | Cancel | selected hatching is refreshed |
| Bitmap | OK | selected bitmap is refreshed |
| Bitmap | Cancel | selected bitmap is refreshed |

Scenario: Reset bitmap properties
When I open the Chart Wall dialogue
And I select Bitmap and change its properties
And I click the Reset button
Then the bitmap is restored to its initial state