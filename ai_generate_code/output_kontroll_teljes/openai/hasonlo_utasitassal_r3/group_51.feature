# Csoport: 51
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-644_Writer_Chart_Legend_PositionAndSize_DLG_UNDO_REDO.html
# Teszt: AOOTest-653_Writer_Chart_Wall_PositionAndSize_DLG_UNDO_REDO.html

Feature: Chart Position and Size Dialog Undo Redo

  Background:
    Given a new Text Document has been created
    When a chart of any type is created in the new document

  Scenario Outline: Test Chart Legend Position and Size Dialog Undo Redo
    Given "<Action>" 
    When "<Mouse_Action>" 
    Then "<Expected_Result>"

    Examples:
      | Action                                                                                   | Mouse_Action                                               | Expected_Result                                                   |
      | Select the legend inside the new created chart                                           | Right click on the legend                                 | The item 'Position and Size...' inside the pop up context menu  |
      | Choose the item 'Position and Size...' item                                               |                                                        | The 'Position and Size' dialog created correctly                |
      | Change value inside spin box 'Position X' to '4'                                         |                                                        |                                                                  |
      | Change value inside spin box 'Position Y' to '2'                                         |                                                        |                                                                  |
      | Press the 'Reset' push button                                                              |                                                        | All changes in step 6-7 return to initial values                |
      | Change the selected point in 'Base Point' to the middle-center one                       |                                                        |                                                                  |
      | Repeat step 6-7                                                                           |                                                        |                                                                  |
      | Press the 'OK' push button                                                                  |                                                        | The dialog closed correctly                                      |
      | Choose item by Main Menu Format-)Position and Size...                                   |                                                        | The 'Position and Size' dialog created correctly                |
      | Press the 'Cancel' push button                                                             |                                                        | The dialog closed correctly                                      |
      | Press short cut key 'CTRL'+Z                                                               |                                                        | The modifications in step 11 should be undone                   |
      | Choose item by Main Menu Edit-)Redo                                                      |                                                        | The modifications undone in 14 should be redone                  |

  Scenario Outline: Test Chart Wall Position and Size Dialog Undo Redo
    Given "<Action>" 
    When "<Mouse_Action>" 
    Then "<Expected_Result>"

    Examples:
      | Action                                                                                   | Mouse_Action                                               | Expected_Result                                                   |
      | Select the Wall inside the new created chart                                              | Right click on the Wall                                   | The item 'Position and Size...' inside the pop up context menu  |
      | Choose the item 'Position and Size...' item                                               |                                                        | The 'Position and Size' dialog created correctly                |
      | Change value inside spin box 'Position X' to '4'                                         |                                                        |                                                                  |
      | Change value inside spin box 'Position Y' to '2'                                         |                                                        |                                                                  |
      | Change value inside spin box 'Width' to '4'                                              |                                                        | The value inside spin box 'Height' should be changed to 2.28   |
      | Press the 'Reset' push button                                                              |                                                        | All changes in step 6-8 return to initial values                |
      | Change the selected point in 'Base Point' to the middle-center one                       |                                                        |                                                                  |
      | Repeat step 6-8                                                                           |                                                        |                                                                  |
      | Press the 'OK' push button                                                                  |                                                        | The dialog closed correctly                                      |
      | Choose item by Main Menu-)Format-)Position and Size...                                   |                                                        | The 'Position and Size' dialog created correctly                |
      | Press the 'Cancel' push button                                                             |                                                        | The dialog closed correctly                                      |
      | Press short cut key 'CTRL'+Z                                                               |                                                        | The modifications in step 10-11 should be undone                |
      | Choose item by Main Menu-)Edit-)Redo                                                     |                                                        | The modifications undone in 15 should be redone                  |
