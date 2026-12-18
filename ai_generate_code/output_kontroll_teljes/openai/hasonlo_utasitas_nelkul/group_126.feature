# Csoport: 126
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart Position and Size Auto Fit

  Background:
    Given I have created a new text document
    And I have created a chart with any type in the new document

  Scenario: Adjusting Legend Position and Size
    Given I select the legend inside the new created chart
    When I right click on the legend
    Then I should see the item 'Position and Size...' inside the pop up context menu
    When I choose the item 'Position and Size...' item
    Then the 'Position and Size' dialog created correctly
    When I change the selected point in 'Base Point' to the bottom-left one
    When I change value inside spin box 'Position Y' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 0.62
    When I change value inside spin box 'Position X' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 0.81
    When I change the selected point in 'Base Point' to the middle-center one
    Then the value inside spin box 'Position Y' changed to 0.31
    When I change value inside spin box 'Position Y' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 3.23
    When I change value inside spin box 'Position X' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 5.90
    When I press the 'Cancel' push button
    Then the dialog closed correctly

  Scenario: Adjusting Wall Position and Size
    Given I select the Wall inside the new created chart
    When I right click on the Wall
    Then I should see the item 'Position and Size...' inside the pop up context menu
    When I choose the item 'Position and Size...' item
    Then the 'Position and Size' dialog created correctly
    When I change the selected point in 'Base Point' in group 'Position' to the bottom-left one
    When I change value inside spin box 'Position Y' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 0.62
    When I change value inside spin box 'Position X' to '0' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 0.81
    When I change the selected point in 'Base Point' in group 'Position' to the middle-center one
    Then the value inside spin box 'Position Y' changed to 0.31
    When I change value inside spin box 'Position Y' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position Y' changed to 3.23
    When I change value inside spin box 'Position X' to '100' and leave focus from said spin box
    Then the value inside spin box 'Position X' changed to 5.90
    When I change the selected point in 'Base Point' in group 'Size' to the bottom-left one
    When I change value inside spin box 'Width' to '0' and leave focus from said spin box
    Then the value inside spin box 'Width' changed to 0.01
    When I change value inside spin box 'Height' to '0' and leave focus from said spin box
    Then the value inside spin box 'Height' changed to 0.02
    When I un-check the check box 'Keep ratio'
    When I change value inside spin box 'Width' to '100' and leave focus from said spin box
    Then the value inside spin box 'Width' changed to 5.71
    When I change value inside spin box 'Height' to '100' and leave focus from said spin box
    Then the value inside spin box 'Height' changed to 5.19
    When I press the 'Cancel' push button
    Then the dialog closed correctly
