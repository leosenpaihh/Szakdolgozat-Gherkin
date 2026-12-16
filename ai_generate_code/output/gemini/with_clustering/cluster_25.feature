# Cluster: 25
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Wall Transparency Configuration

Background:
Given a new Text Document is created
And a 2D chart is inserted via the main menu
And the Chart Wall dialogue is triggered by double clicking the chart

Scenario Outline: Modify and apply or cancel chart wall transparency settings
Given the user selects the Area tab and sets the Fill type to <fill_type>
And the user navigates to the Transparency tab
And the user sets transparency to no transparency
And the user adjusts the transparency value from 0% to 100%
And the user modifies <gradient_properties> for the area
And the user performs the same configuration for <fill_type>
When the user clicks the <action> button on the dialogue
Then the changes should be <outcome>
And undo and redo functionality should work correctly

Examples:
| fill_type | gradient_properties | action | outcome |
| Color | CenterX, CenterY, Angle, Border, Start Value, End Value | CANCEL | not applied |
| Gradient | CenterX, CenterY, Angle, Border, Start Value, End Value | OK | applied correctly |
| Hatching | CenterX, CenterY, Angle, Border, Start Value, End Value | OK | applied correctly |
| Bitmap | CenterX, CenterY, Angle, Border, Start Value, End Value | OK | applied correctly |