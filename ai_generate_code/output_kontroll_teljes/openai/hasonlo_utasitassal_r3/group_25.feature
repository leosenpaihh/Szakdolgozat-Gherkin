# Csoport: 25
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-640_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_Cancel.html
# Teszt: AOOTest-641_Writer_2D_Chart_ChartWall_TransparencyTab_Via_ContextMenu_OK.html

Feature: Chart Wall Transparency Tab Functionality

  Background:
    Given a new text document is created
    When the user goes to the main menu, selects Insert -> Object -> Chart, and creates a 2D chart
    And the user double clicks on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Verify chart wall transparency functionality
    Given the user goes to the Area tab and selects color from the drop down combo box from Fill
    When the user goes to the Transparency tab
    And selects transparency mode and changes its value by up/down arrow from 0% to 100%
    Then verify the color becomes increasingly transparent as the value increases
    And when the value is 100%, it becomes a blank area
    And the user selects gradient radio button and changes the type, CenterX, CenterY, Angle, Border, Start Value, and End Value
    Then verify the style changes accordingly
    And repeat steps for <style>
    When the user clicks on the <button> button of the dialogue
    Then verify <changes> applies correctly
    And click undo/redo from the edit menu
    Then verify undo and redo works correctly

  Examples:
    | style     | button | changes                |
    | Gradient  | CANCEL | NO changes             |
    | Hatching  | CANCEL | NO changes             |
    | Bitmap    | CANCEL | NO changes             |
    | Gradient  | OK     | All the changes apply   |
    | Hatching  | OK     | All the changes apply   |
    | Bitmap    | OK     | All the changes apply   |
