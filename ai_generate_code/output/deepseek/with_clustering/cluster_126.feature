# Cluster: 126
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Position and Size AutoFit

  Background:
    Given a new Text Document is created
    And a chart with any type is created in the document

  Scenario: Legend Position and Size AutoFit
    When the legend inside the chart is selected
    And the legend is right-clicked
    Then the item 'Position and Size...' appears in the pop up context menu
    When 'Position and Size...' is chosen
    Then the 'Position and Size' dialog is created correctly
    When the selected point in 'Base Point' is changed to the bottom-left one
    And the value inside spin box 'Position Y' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Position Y' is changed to 0.62
    When the value inside spin box 'Position X' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Position X' is changed to 0.81
    When the selected point in 'Base Point' is changed to the middle-center one
    Then the value inside spin box 'Position Y' is changed to 0.31
    When the value inside spin box 'Position Y' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Position Y' is changed to 3.23
    When the value inside spin box 'Position X' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Position X' is changed to 5.90
    When the 'Cancel' push button is pressed
    Then the dialog is closed correctly

  Scenario: Wall Position and Size AutoFit
    When the Wall inside the chart is selected
    And the Wall is right-clicked
    Then the item 'Position and Size...' appears in the pop up context menu
    When 'Position and Size...' is chosen
    Then the 'Position and Size' dialog is created correctly
    When the selected point in 'Base Point' in group 'Position' is changed to the bottom-left one
    And the value inside spin box 'Position Y' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Position Y' is changed to 0.62
    When the value inside spin box 'Position X' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Position X' is changed to 0.81
    When the selected point in 'Base Point' in group 'Position' is changed to the middle-center one
    Then the value inside spin box 'Position Y' is changed to 0.31
    When the value inside spin box 'Position Y' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Position Y' is changed to 3.23
    When the value inside spin box 'Position X' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Position X' is changed to 5.90
    When the selected point in 'Base Point' in group 'Size' is changed to the bottom-left one
    And the value inside spin box 'Width' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Width' is changed to 0.01
    When the value inside spin box 'Height' is changed to '0' and focus is left from said spin box
    Then the value inside spin box 'Height' is changed to 0.02
    When the check box 'Keep ratio' is unchecked
    And the value inside spin box 'Width' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Width' is changed to 5.71
    When the value inside spin box 'Height' is changed to '100' and focus is left from said spin box
    Then the value inside spin box 'Height' is changed to 5.19
    When the 'Cancel' push button is pressed
    Then the dialog is closed correctly