# Cluster: 126
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
Feature: Chart Legend Position and Size Adjustment

  Background:
    Given a new text document is created
    And a chart of any type is created in the document
    And the legend inside the created chart is selected

  Scenario: Adjusting the legend position and size
    When I right-click on the legend
    Then the item 'Position and Size...' should be available in the pop-up context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog should be created correctly
    When I change the selected point in 'Base Point' to the bottom-left one
    And I change the value inside the spin box 'Position Y' to '0' and leave focus from said spin box
    Then the value inside the spin box 'Position Y' should change to 0.62
    And I change the value inside the spin box 'Position X' to '0' and leave focus from said spin box
    Then the value inside the spin box 'Position X' should change to 0.81
    When I change the selected point in 'Base Point' to the middle-center one
    Then the value inside the spin box 'Position Y' should change to 0.31
    When I change the value inside the spin box 'Position Y' to '100' and leave focus from said spin box
    Then the value inside the spin box 'Position Y' should change to 3.23
    When I change the value inside the spin box 'Position X' to '100' and leave focus from said spin box
    Then the value inside the spin box 'Position X' should change to 5.90
    When I press the 'Cancel' push button
    Then the dialog should close correctly

# Source: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html
Feature: Chart Wall Position and Size Auto Fit

  Background:
    Given a new text document is created
    And a chart of any type is created in the document
    And the wall inside the new created chart is selected

  Scenario: Adjusting Chart Wall Position and Size
    When the user right clicks on the wall
    Then the item 'Position and Size...' is displayed in the pop-up context menu
    When the user chooses the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When the user changes the selected point in 'Base Point' in group 'Position' to the bottom-left one
    When the user changes the value inside spin box 'Position Y' to '0' and leaves focus from said spin box
    Then the value inside spin box 'Position Y' is changed to 0.62
    When the user changes the value inside spin box 'Position X' to '0' and leaves focus from said spin box
    Then the value inside spin box 'Position X' is changed to 0.81
    When the user changes the selected point in 'Base Point' in group 'Position' to the middle-center one
    Then the value inside spin box 'Position Y' is changed to 0.31
    When the user changes the value inside spin box 'Position Y' to '100' and leaves focus from said spin box
    Then the value inside spin box 'Position Y' is changed to 3.23
    When the user changes the value inside spin box 'Position X' to '100' and leaves focus from said spin box
    Then the value inside spin box 'Position X' is changed to 5.90
    When the user changes the selected point in 'Base Point' in group 'Size' to the bottom-left one
    When the user changes the value inside spin box 'Width' to '0' and leaves focus from said spin box
    Then the value inside spin box 'Width' is changed to 0.01
    When the user changes the value inside spin box 'Height' to '0' and leaves focus from said spin box
    Then the value inside spin box 'Width' is changed to 0.02
    When the user un-checks the check box 'Keep ratio'
    When the user changes the value inside spin box 'Width' to '100' and leaves focus from said spin box
    Then the value inside spin box 'Width' is changed to 5.71
    When the user changes the value inside spin box 'Height' to '100' and leaves focus from said spin box
    Then the value inside spin box 'Height' is changed to 5.19
    When the user presses the 'Cancel' push button
    Then the dialog closes correctly

