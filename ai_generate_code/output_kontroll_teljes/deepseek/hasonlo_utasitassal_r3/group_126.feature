# Csoport: 126
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Position and Size Dialog AutoFit

  Scenario: Writer Chart Legend Position and Size AutoFit
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When the legend inside the new chart is selected
    And the legend is right-clicked
    And the item 'Position and Size...' is chosen from the pop up context menu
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

  Scenario: Writer Chart Wall Position and Size AutoFit
    Given a new Text Document is created
    And a chart with any type is created in the new document
    When the Wall inside the new chart is selected
    And the Wall is right-clicked
    And the item 'Position and Size...' is chosen from the pop up context menu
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
