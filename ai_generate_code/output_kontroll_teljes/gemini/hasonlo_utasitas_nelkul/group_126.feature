# Csoport: 126
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart element position and size autofit

  Background:
    Given a new text document is created
    And a chart is created in the document

  Scenario: AOOTest-643 Writer Chart Legend PositionAndSize AutoFit
    When I select the legend inside the chart
    And I right click on the legend
    Then the Position and Size option is available in the context menu
    When I choose the Position and Size item
    Then the Position and Size dialog is displayed
    When I change the Base Point to bottom-left
    And I set Position Y to 0
    Then the value inside spin box Position Y is 0.62
    When I set Position X to 0
    Then the value inside spin box Position X is 0.81
    When I change the Base Point to middle-center
    Then the value inside spin box Position Y is 0.31
    When I set Position Y to 100
    Then the value inside spin box Position Y is 3.23
    When I set Position X to 100
    Then the value inside spin box Position X is 5.90
    And I press the Cancel button
    Then the dialog is closed

  Scenario: AOOTest-652 Writer Chart Wall PositionAndSize AutoFit
    When I select the Wall inside the chart
    And I right click on the Wall
    Then the Position and Size option is available in the context menu
    When I choose the Position and Size item
    Then the Position and Size dialog is displayed
    When I change the Base Point in group Position to bottom-left
    And I set Position Y to 0
    Then the value inside spin box Position Y is 0.62
    When I set Position X to 0
    Then the value inside spin box Position X is 0.81
    When I change the Base Point in group Position to middle-center
    Then the value inside spin box Position Y is 0.31
    When I set Position Y to 100
    Then the value inside spin box Position Y is 3.23
    When I set Position X to 100
    Then the value inside spin box Position X is 5.90
    And I change the Base Point in group Size to bottom-left
    And I set Width to 0
    Then the value inside spin box Width is 0.01
    And I set Height to 0
    Then the value inside spin box Width is 0.02
    When I uncheck the Keep ratio checkbox
    And I set Width to 100
    Then the value inside spin box Width is 5.71
    When I set Height to 100
    Then the value inside spin box Height is 5.19
    And I press the Cancel button
    Then the dialog is closed
