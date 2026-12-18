# Csoport: 126
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart Position and Size Dialog

  Background:
    Given a new text document is created
    And a chart of any type is created in the new document

  Scenario Outline: Adjusting position and size for <element>
    Given <element> is selected
    When I right click on <element>
    Then the item 'Position and Size...' is present in the context menu
    When I choose the item 'Position and Size...'
    Then the 'Position and Size' dialog is created correctly
    When I change the selected point in 'Base Point' to the bottom-left one
    When I change value inside spin box 'Position Y' to '<posY1>' and leave focus
    Then the value inside spin box 'Position Y' changed to <resultY1>
    When I change value inside spin box 'Position X' to '<posX1>' and leave focus
    Then the value inside spin box 'Position X' changed to <resultX1>
    When I change the selected point in 'Base Point' to the middle-center one
    Then the value inside spin box 'Position Y' changed to <resultY2>
    When I change value inside spin box 'Position Y' to '<posY2>' and leave focus
    Then the value inside spin box 'Position Y' changed to <resultY3>
    When I change value inside spin box 'Position X' to '<posX2>' and leave focus
    Then the value inside spin box 'Position X' changed to <resultX2>
    When I press the 'Cancel' push button
    Then the dialog closed correctly

  Examples:
    | element | posY1 | resultY1 | posX1 | resultX1 | resultY2 | posY2 | resultY3 | posX2 | resultX2 |
    | Legend  | 0     | 0.62     | 0     | 0.81     | 0.31     | 100   | 3.23     | 100   | 5.90     |
    | Wall    | 0     | 0.62     | 0     | 0.81     | 0.31     | 100   | 3.23     | 100   | 5.90     |
  
  Scenario Outline: Adjusting size for Wall
    Given Wall is selected
    When I change the selected point in 'Base Point' in group 'Size' to the bottom-left one
    When I change value inside spin box 'Width' to '<width1>' and leave focus
    Then the value inside spin box 'Width' changed to <resultW1>
    When I change value inside spin box 'Height' to '<height1>' and leave focus
    Then the value inside spin box 'Height' changed to <resultH1>
    When I un-check the check box 'Keep ratio'
    When I change value inside spin box 'Width' to '<width2>' and leave focus
    Then the value inside spin box 'Width' changed to <resultW2>
    When I change value inside spin box 'Height' to '<height2>' and leave focus
    Then the value inside spin box 'Height' changed to <resultH2>
    When I press the 'Cancel' push button
    Then the dialog closed correctly

  Examples:
    | width1 | resultW1 | height1 | resultH1 | width2 | resultW2 | height2 | resultH2 |
    | 0      | 0.01     | 0      | 0.02     | 100    | 5.71     | 100     | 5.19     |
