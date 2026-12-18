# Csoport: 88
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Borders Configuration

Background:
Given I have a new Text Document
And I have inserted a 2D chart

Scenario: Configure Chart Wall borders with OK button
When I double click on the chart to trigger the Chart Wall dialogue
And I go to the borders tab
And I select a style from the styles drop down combo box
Then the style in the blank area of the dialogue should change
And I select a color from the color drop down combo box
Then the border color in the blank area should change
And I adjust the width in the width drop down combo box
Then the border width should increase or reduce
And I set the transparency to "0%", "35%", "50%", "75%", and "100%"
Then the border should disappear at "100%" and become increasingly vague as the value increases
And I click on the OK button
Then all selected styles should apply to the chart successfully
And I perform undo and redo actions
Then undo and redo should work correctly

Scenario Outline: Configure Chart Wall borders with Cancel button
When I double click on the chart to trigger the Chart Wall dialogue
And I go to the borders tab
And I select a style "<style>"
And I select a color "<color>"
And I adjust the width "<width>"
And I set the transparency to "<transparency>"
And I click on the CANCEL button
Then all selected styles should NOT apply to the chart
And I perform undo and redo actions
Then undo and redo should work correctly

Examples:
| style   | color | width | transparency |
| Solid   | Red   | 1.00  | 50%          |
| Dashed  | Blue  | 2.00  | 100%         |
