# Csoport: 88
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-638_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Borders Tab Functionality

  Background:
    Given I have created a new text document
    And I have inserted an object chart to create a 2D chart

  Scenario Outline: Applying and Canceling Chart Wall Border Styles
    When I double click on the chart to trigger the Chart Wall dialogue
    Then the Chart Wall dialogue should pop out
    When I select "<style>" from the styles drop down combo box
    Then the style should change according to the choice
    When I select "<color>" from the color drop down combo box
    Then the border color should change according to the choice
    When I adjust the border width to "<width>"
    Then the width of the border should increase or reduce
    When I set the transparency to "<transparency>"
    Then the border will disappear when using 100%, and the border will become increasingly vague as the value increases
    When I repeat the previous steps 
    And I click on the "<button>" button from the dialogue
    Then all selected styles will <apply_status> to the chart

  Examples:
    | style          | color  | width | transparency | button | apply_status          |
    | any one style  | any color | arbitrary width | arbitrary transparency | OK     | apply successfully     |
    | any one style  | any color | arbitrary width | arbitrary transparency | CANCEL | NOT apply to the chart |
