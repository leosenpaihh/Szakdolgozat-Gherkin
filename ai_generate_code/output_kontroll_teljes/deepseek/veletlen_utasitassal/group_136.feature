# Csoport: 136
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Apply Graphic Styles and Chart Wall Borders

  Scenario: Apply Graphic Style to paragraphs
    Given a new Text Document
    And some paragraphs are entered
    When the cursor is in one paragraph and the Format - Bullets and Numbering menu is opened in the Graphics tab
    Then the Graphic style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened and another Graphic style is selected and OK is clicked
    Then the new Graphic style is applied to the paragraph
    When multiple paragraphs are selected and a Graphic style is applied
    Then the Graphic style is applied to the paragraphs
    When different Graphics are applied to other paragraphs
    Then the Graphic styles are applied to the paragraphs

  Scenario: Modify Chart Wall border properties via context menu
    Given a new Text Document
    And a 2D chart is inserted via Insert - Object - Chart
    When the chart is double-clicked to open the Chart Wall dialog and the Borders tab is selected
    Then the Chart Wall dialog should pop out
    When any style is selected from the line property styles drop down combo box
    Then the style changes according to the choice in the blank area of the dialog
    When any color is selected from the color drop down combo box
    Then the border color changes according to the choice in the blank area below
    When the width drop down combo box up/down arrow is clicked to increase or reduce the border width
    Then the border width increases or reduces
    When transparency values such as 0%, 35%, 50%, 75%, and 100% are set
    Then the border disappears at 100% and becomes increasingly vague as the value increases
    When steps 4 to 7 are repeated several times
    Then the result is saved as above
    When OK is clicked in the dialog
    Then all selected styles apply to the chart successfully
    When undo and redo are clicked from the edit menu
    Then undo and redo work correctly
