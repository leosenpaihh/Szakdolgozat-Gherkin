# Csoport: 126
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-643_Writer_Chart_Legend_PositionAndSize_AutoFit.html
# Teszt: AOOTest-652_Writer_Chart_Wall_PositionAndSize_AutoFit.html

Feature: Chart Element Position and Size Modification

Background:
  Given a new text document is created
  And a chart is created in the document

Scenario Outline: Modify position and size of chart elements
  Given the <element> is selected
  When the user opens the Position and Size dialog
  And the user changes the Base Point to <base_point>
  And the user updates Position Y to <pos_y>
  And the user updates Position X to <pos_x>
  Then the spin box values should update to <exp_y> and <exp_x>
  And the user cancels the dialog

  Examples:
    | element | base_point      | pos_y | pos_x | exp_y | exp_x |
    | Legend  | bottom-left     | 0     | 0     | 0.62  | 0.81  |
    | Legend  | middle-center   | 100   | 100   | 3.23  | 5.90  |
    | Wall    | bottom-left     | 0     | 0     | 0.62  | 0.81  |
    | Wall    | middle-center   | 100   | 100   | 3.23  | 5.90  |

Scenario: Modify size of the chart wall
  Given the Wall is selected
  When the user opens the Position and Size dialog
  And the user sets Base Point in Size group to bottom-left
  And the user sets Width to 0 and Height to 0
  Then the spin box values should update to 0.01 and 0.02
  When the user unchecks Keep ratio
  And the user sets Width to 100 and Height to 100
  Then the spin box values should update to 5.71 and 5.19
  And the user cancels the dialog
