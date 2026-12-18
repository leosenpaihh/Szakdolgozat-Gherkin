# Csoport: 136
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Apply Graphic to Paragraphs

  Background:
    Given a new text document

  Scenario: Apply and change graphic styles for a paragraph
    When I input some paragraphs
    And I move the cursor in one paragraph and select menu Format -> Bullets and Numbering in Graphics tab
    Then the graphic style is applied to the paragraph
    When I reopen Bullets and Numbering dialog, select another graphic style and click OK
    Then the new graphic style is applied to the paragraph
    When I select multiple paragraphs and apply a graphic style
    Then the graphic style is applied to the paragraphs
    When I apply a different graphic to other paragraphs
    Then the graphic styles are applied to the paragraphs

Feature: Chart Wall Borders Tab via Context Menu

  Background:
    Given a new text document
    And I go to the main menu and select Insert -> Object -> Chart to create a 2D chart

  Scenario: Modify chart wall border properties
    When I double click on the chart to trigger the Chart Wall dialogue and go to borders tab
    Then the Chart Wall dialogue should pop out
    When I select any one style from the styles drop down combo box
    Then the style should change according to my choice
    When I select any color from the color drop down combo box
    Then the border color should change according to my choice
    When I click on the up/down arrow in the width drop down combo box to increase/reduce the width for the border
    Then the width of the border will increase or reduce
    When I set the value for transparency, such as 0%, 35%, 50%, 75% and 100%
    Then the border will disappear when using 100%, and the border will become increasingly vague as the transparency value increases
    When I repeat the previous steps several times
    Then the result should remain the same
    When I click on the OK button from the dialogue
    Then all selected styles will apply to the chart successfully
    When I click undo and redo from the edit menu
    Then undo and redo should work correctly
