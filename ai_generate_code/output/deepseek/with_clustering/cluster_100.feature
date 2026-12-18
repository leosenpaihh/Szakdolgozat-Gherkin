# Cluster: 100
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 100
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-1885_Insert_Chart_Dialogue-Chart_Type-Column.html
Feature: Verify accessibility of Chart Wizard dialog in Calc

  Scenario: Insert Chart dialog accessibility verification
    Given Screen Reader Tools can be launched successfully
    When Launch AOO and create a new Calc spreadsheet
    And Select a range of data
    And Select Insert -> Chart on main menu by keyboard
    Then The Insert Chart menu item will be highlighted
    When Select Chart Type-Column in list at the left side and check this dialog
    Then The dialog has visual focus
    When Press Tab/Shift+Tab or Arrow key to navigate to each control in current dialog in order
    Then The controls can be navigated in order from top to bottom and left to right
    And There is a visible focus indicator at all times
    And The control with focus can be visually identified such as highlighting, focus rectangles and a visible insertion caret
    When Listen with Screen Reader Tools
    Then Screen Reader Tools announces the appropriate information
    And The information of the control can be announced correctly when get focus including Name, Label, Type, Content, State, and how to interact with it
    And Screen Reader Tools follows the keyboard focus as move between the controls

