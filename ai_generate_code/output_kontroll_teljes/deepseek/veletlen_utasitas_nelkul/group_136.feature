# Csoport: 136
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Apply Graphic to paragraph

Scenario: Apply and modify Graphic styles on paragraphs
Given a new Text Document is created
And some paragraphs are input
When the cursor is moved into one paragraph and the menu Format -> Bullets and Numbering is selected in the Graphics tab
Then the Graphic style is applied to the paragraph
When the Bullets and Numbering dialog is reopened and another Graphic style is selected and OK is clicked
Then the new Graphic style is applied to the paragraph
When multiple paragraphs are selected and a Graphic style is applied
Then the Graphic style is applied to the paragraphs
When different Graphics are applied to other paragraphs
Then the Graphic styles are applied to the paragraphs

Feature: Writer 2D Chart Chart Wall Borders Tab via Context Menu OK

Scenario: Modify Chart Wall border properties via the Borders tab
Given a new Text Document is created
And the main menu Insert -> Object -> Chart is selected to create a 2D chart
When the chart is double-clicked to trigger the Chart Wall dialogue and the Borders tab is opened
Then the Chart Wall dialogue should pop out
When any one style is selected from the styles drop-down combo box in the line property dialogue
Then the style in the blank area of the dialogue should change according to the choice
When any color is selected from the color drop-down combo box
Then the border color in the blank area below should change according to the choice
When the up/down arrow in the width drop-down combo box is clicked to increase or reduce the border width
Then the width of the border should increase or reduce
When the transparency value is set to values such as 0%, 35%, 50%, 75% and 100%
Then the border should disappear at 100% and become increasingly vague as the value increases
When the previous steps are repeated several times
Then the results should be the same as above
When the OK button in the dialogue is clicked
Then all selected styles should apply to the chart successfully
When undo and redo are clicked from the edit menu
Then undo and redo should work correctly
