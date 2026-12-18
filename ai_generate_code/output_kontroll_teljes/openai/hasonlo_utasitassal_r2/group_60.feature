# Csoport: 60
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Functionality

  Background:
    Given a new text document is created
    When the user goes to the main menu and selects Insert > Object > Chart to create a 2D chart
    And the user double clicks on the chart to trigger the Chart Wall dialogue

  Scenario Outline: Apply Fill Color and Validate Functionality
    When the user selects "<fill_type>" from the Fill combo box
    And the user selects "<option>" from the color panel
    And the user clicks the "<action>" button
    Then <result>

    Examples:
      | fill_type | option        | action | result                                                         |
      | Color     | any color     | OK     | The selected color will apply to the fill the background of the chart  |
      | Color     | any color     | Cancel | The selected color will NOT apply to the background of the chart      |
      | Gradient  | any gradient   | OK     | The selected gradient will be refreshed                                       |
      | Hatching  | any hatching   | OK     | The selected hatching will refresh in the bottom in the right way         |
      | Bitmap    | any bitmap     | OK     | The selected bitmap will be refreshed                                        |
    
  Scenario: Verify Undo and Redo Functionality
    When the user clicks undo/redo from the edit menu
    Then verify the undo and redo works correctly

  Scenario Outline: Change Chart Wall Properties and Validate
    When the user reopens the chart wall dialogue
    And the user selects "<type>" and modifies properties
    And the user clicks the reset button
    Then verify changes will be refreshed correctly

    Examples:
      | type     |
      | Bitmap   |
      | Hatching |
    
  Scenario Outline: Validate Chart Wall Functionality After Editing
    When the user opens the chart wall dialogue again
    And the user selects "<type>" 
    Then verify the <type> will change according to the selection

    Examples:
      | type     |
      | Color    |
      | Gradient |
      | Hatching |
