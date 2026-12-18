# Csoport: 88
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Borders Tab Functionality

  Background: 
    Given I have a new text document 

  Scenario Outline: Modify Chart Wall Borders
    When I navigate to the main menu and select Insert -> Object -> Chart to create a 2D chart
    And I double click on the chart to open the Chart Wall dialogue
    And I select a style from the styles drop down combo box
    Then I verify the style changes in the dialogue
    And I select a color from the color drop down combo box
    Then I verify the border color changes in the dialogue
    And I adjust the width of the border using the width drop down combo box
    Then I verify the border width changes accordingly
    And I set the transparency value to <transparency>
    Then I verify the border visibility changes according to the transparency value
    And I repeat the style, color, width, and transparency adjustments several times
    And I click on the <button> button
    Then I verify all selected styles will <apply> to the chart
    And I click undo and redo from the edit menu
    Then I verify undo and redo work correctly

  Examples:
    | transparency | button | apply         |
    | 0%           | OK     | apply         |
    | 35%          | OK     | apply         |
    | 50%          | OK     | apply         |
    | 75%          | OK     | apply         |
    | 100%         | OK     | apply         |
    | 0%           | CANCEL  | not apply     |
    | 35%          | CANCEL  | not apply     |
    | 50%          | CANCEL  | not apply     |
    | 75%          | CANCEL  | not apply     |
    | 100%         | CANCEL  | not apply     |
