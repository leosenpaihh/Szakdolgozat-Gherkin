# Csoport: 88
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Border Styling

  Background:
    Given a new text document

  Scenario: Apply styles to chart wall borders successfully
    When I go to the main menu, select Insert, Object, and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select any style from the styles drop down combo box
    Then the style in the blank area of the dialogue should change according to the choice
    When I select any color from the color drop down combo box
    Then the color of the border in the blank area below should change according to the choice
    When I increase or reduce the width for the border using the width drop down combo box
    Then the width of the border will increase or reduce
    When I set the value for transparency to 0%, 35%, 50%, 75%, and 100%
    Then the border will disappear when using 100%, and the border will become increasingly vague as the value increases
    When I repeat the style and color selection steps several times
    And I click on the OK button from the dialogue
    Then all selected styles will apply to the chart successfully
    And I click undo and redo from the edit menu
    Then undo and redo work correctly

  Scenario: Cancel chart wall border styling
    When I go to the main menu, select Insert, Object, and create a 2D chart
    And I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select any style from the styles drop down combo box
    Then the style in the blank area of the dialogue should change according to the choice
    When I select any color from the color drop down combo box
    Then the color of the border in the blank area below should change according to the choice
    When I increase or reduce the width for the border using the width drop down combo box
    Then the width of the border will increase or reduce
    When I set the value for transparency to 0%, 35%, 50%, 75%, and 100%
    Then the border will disappear when using 100%, and the border will become increasingly vague as the value increases
    When I repeat the style and color selection steps several times
    And I click on the CANCEL button from the dialogue
    Then all selected styles will NOT apply to the chart
    And I click undo and redo from the edit menu
    Then undo and redo work correctly
