# Cluster: 100
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 100
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-1885_Insert_Chart_Dialogue-Chart_Type-Column.html
Feature: Verify Object information and display feature accessibility of Chart Wizard dialog

Background:
Given the Screen Reader Tools are launched successfully
And a new AOO Calc file is created

Scenario: Verify accessibility of Chart Type-Column in Chart Wizard dialog
Given a range of data is selected
When I select Insert then Chart on the main menu using the keyboard
Then the Chart Wizard dialog is highlighted
When I select Chart Type-Column in the list on the left side
Then the dialog has visual focus
When I press Tab or Shift+Tab or Arrow keys to navigate through each control in the dialog
Then the controls are navigated in order from top to bottom and left to right
And there is a visible focus indicator at all times
And the control with focus is visually identified
When I listen with the Screen Reader Tools
Then the Screen Reader Tools announce the correct name, label, type, content, and state of each control
And the Screen Reader Tools follow the keyboard focus as I move between controls

