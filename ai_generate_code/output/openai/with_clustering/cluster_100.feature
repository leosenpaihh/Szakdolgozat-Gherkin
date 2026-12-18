# Cluster: 100
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 100
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-1885_Insert_Chart_Dialogue-Chart_Type-Column.html
Feature: Chart Wizard Dialog Accessibility Verification

  Background:
    Given Screen Reader Tools are available
    And AOO is launched and a new Calc file is created

  Scenario: Verify accessibility of "Chart Wizard" dialog
    When a range of data is selected
    And Insert -> Chart is selected from the main menu using the keyboard
    And Chart Type - Column is selected in the dialog
    Then the dialog should have visual focus
    And Tab/Shift+Tab or Arrow keys can navigate through each control in the dialog
    And there is a visible focus indicator at all times
    And the Screen Reader announces the appropriate information when a control receives focus
    And the information about the control is announced correctly
    And the keyboard focus can be followed as it moves between controls

