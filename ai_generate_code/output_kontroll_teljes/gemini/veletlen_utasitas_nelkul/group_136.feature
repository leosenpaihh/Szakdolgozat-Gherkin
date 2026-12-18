# Csoport: 136
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Graphics and Chart Formatting

Scenario: Apply Graphic to paragraph
  Given I have a new text document
  And I have inputted some paragraphs
  When I move the cursor in a paragraph and select Format then Bullets and Numbering in the Graphics tab
  Then the Graphic style is applied to the paragraph
  When I reopen the Bullets and Numbering dialog and select another Graphic style and click OK
  Then the new Graphic style is applied to the paragraph
  When I select multiple paragraphs and apply a Graphic style
  Then the Graphic style is applied to the paragraphs
  When I apply different Graphics to other paragraphs
  Then the Graphic styles are applied to the paragraphs

Scenario Outline: Configure 2D Chart Wall borders via Context Menu
  Given I have a new text document
  And I have inserted a 2D chart
  When I double click on the chart to trigger the Chart Wall dialogue and go to the borders tab
  Then the Chart Wall dialogue should pop out
  When I select a style from the styles drop down
  Then the style in the blank area of the dialogue should change
  When I select a color from the color drop down
  Then the border color in the blank area should change
  When I adjust the width using the arrow controls
  Then the width of the border should increase or reduce
  When I set the transparency to <transparency>
  Then the border appearance should update according to the transparency value
  When I click on the OK button
  Then all selected styles should be applied to the chart successfully
  When I click undo and redo from the edit menu
  Then undo and redo should work correctly

  Examples:
    | transparency |
    | 0%           |
    | 35%          |
    | 50%          |
    | 75%          |
    | 100%         |
