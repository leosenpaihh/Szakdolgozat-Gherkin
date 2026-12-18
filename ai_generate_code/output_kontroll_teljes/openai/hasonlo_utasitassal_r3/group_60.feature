# Csoport: 60
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-637_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_OK.html
# Teszt: AOOTest-636_Writer_2D_Chart_ChartWall_AreaTab_Via_ContextMenu_Cancel.html

Feature: Chart Wall Functionality 

  Background: 
    Given a new text document is created 
    And the user goes to the main menu and selects Insert -> Object -> Chart to create a 2D chart 
    And the user double clicks on the chart to trigger the Chart Wall dialogue 

  Scenario Outline: Change chart background 
    When the user selects <fill_type> from the Fill dropdown combo box 
    And selects <item> 
    And clicks the <button> button 
    Then <verification> 

    Examples: 
      | fill_type | item       | button | verification                                                    |
      | Color     | any color  | OK     | The selected color will apply to the fill the background of the chart |
      | Color     | any color  | Cancel | The selected color will NOT apply to the background of the chart     |
      | Gradient   | any gradient| OK     | The selected gradient will be refreshed                                 |
      | Hatching   | any hatching| OK    | The selected hatching will refresh in the bottom in the right way      |
      | Bitmap     | any bitmap  | OK    | The selected bitmap will be refreshed                                   |

  Scenario: Verify Undo/Redo Functionality 
    When the user clicks undo/redo from the edit menu 
    Then verify the undo and redo works correctly 

  Scenario Outline: Change chart properties 
    When the user reopens the chart wall dialogue 
    And selects <change_type> 
    Then <verification> 

    Examples: 
      | change_type           | verification                          |
      | color                 | The color will change according to the selection      |
      | gradient              | The selected gradient will be refreshed                     |
      | hatching              | Changes will be refreshed correctly                        |
      | bitmap                | The selected bitmap will be refreshed                      |

  Scenario: Reset Bitmap Properties 
    When the user reopens the chart wall dialogue and changes the properties of the bitmap 
    And hits the reset button 
    Then the bitmap will be stored to the initial one
