# Csoport: 95
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Functionality of Validity Dialog

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario Outline: Select multiple cell range
    When the user clicks 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    When the user switches to the 'Criteria' tab, selects 'Cell range' from 'Allow' and puts mouse focus into 'Value' edit
    Then the Validity-Reference Dialog should present as a modeless dialog
    When the user clicks the cell ranges outside the dialog, presses mouse left button, and drags mouse slips over the target cell range "<CellRange>"
    Then the hover indicate should show as the red solid line
    When the user releases the mouse left button when completing the selection of the target cell range
    Then the hover indicate should show as the blue solid line
    When the user switches back to 'Validity' dialog and clicks 'OK' button in the dialog
    Then a message box should pop up

  Examples:
    | CellRange             |
    | $A.$C$12:$E$15       |

  Scenario Outline: Use mouse to pick up date area
    When the user clicks 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    When the user switches to the 'Criteria' tab, selects 'Cell range' from 'Allow' and puts mouse focus into 'Value' field
    Then the Validity-Reference Dialog should present as a modeless dialog
    When the user clicks the cell ranges outside the dialog, presses mouse left button, and drags mouse slips over the target cell range "<FirstCellRange>"
    Then the hover indicate should show as the red solid line
    When the user releases the mouse left button when completing the selection of the target cell
    Then the hover indicate should show as the blue solid line
    When the user keeps the mouse cursor outside the 'Validity' dialog, presses mouse left button, and drags mouse slips over other cell range "<SecondCellRange>"
    Then the hover indicate should show as the red solid line
    When the user releases the mouse left button when completing the selection of the target cell
    Then the hover indicate should show as the blue solid line

  Examples:
    | FirstCellRange       | SecondCellRange      |
    | $A.$C$12:$E$15      | $A.$H$8:$I$11       |
