# Csoport: 95
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Validity Dialog Cell Range Selection

Background:
Given the application is launched
And a new spreadsheet document is created
When the user opens the Validity dialog via Data-Validity
And the user selects Cell range from the Allow dropdown in the Criteria tab
And the user puts mouse focus into the Value field

Scenario Outline: Select cell ranges in the Validity dialog
When the user clicks and drags the mouse over the target cell range "<range>"
Then a red solid line hover indicator is shown
When the user releases the mouse button
Then a blue solid line hover indicator is shown

Examples:
| range |
| $A.$C$12:$E$15 |

Scenario: Update cell range selection multiple times
When the user clicks and drags the mouse over the cell range "$A.$C$12:$E$15"
Then a red solid line hover indicator is shown
When the user releases the mouse button
Then a blue solid line hover indicator is shown
When the user clicks and drags the mouse over the cell range "$A.$H$8:$I$11"
Then a red solid line hover indicator is shown
When the user releases the mouse button
Then a blue solid line hover indicator is shown

Scenario: Complete validity dialog process
When the user clicks the OK button in the Validity dialog
Then a message box pops up
