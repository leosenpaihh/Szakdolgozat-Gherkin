# Csoport: 95
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Data Validity Cell Range Selection

Scenario: Select multiple cell ranges outside the Validity dialog
Given the application is launched successfully
And a new SC document is created successfully
When the user clicks Data->Validity
Then the Validity dialog pops up
When the user switches to the Criteria tab and selects Cell range from Allow and puts mouse focus into the Value edit
Then the Validity-Reference Dialog is presented as a modeless dialog
When the user clicks cell ranges outside the dialog, presses mouse left button, and drags over the target cell range such as $A.$C$12:$E$15
Then the hover indicator shows as the red solid line
When the user releases mouse left button after completing the selection of the target cell range
Then the hover indicator shows as the blue solid line
When the user switches back to the Validity dialog and clicks OK
Then a msgbox pops up

Scenario: Use mouse to pick up date area
Given the application is launched successfully
And a new SC document is created successfully
When the user clicks Data->Validity
Then the Validity dialog pops up
When the user switches to the Criteria tab and selects Cell range from Allow and puts mouse focus into the Value field
Then the Validity-Reference Dialog is presented as a modeless dialog
When the user clicks cell ranges outside the dialog, presses mouse left button, and drags over the target cell range such as $A.$C$12:$E$15
Then the hover indicator shows as the red solid line
When the user releases mouse left button after completing the selection of the target cell
Then the hover indicator shows as the blue solid line
When the user keeps the mouse cursor outside the Validity dialog, presses mouse left button, and drags over other cell range such as $A.$H$8:$I$11
Then the hover indicator shows as the red solid line
When the user releases mouse left button after completing the selection of the target cell
Then the hover indicator shows as the blue solid line
