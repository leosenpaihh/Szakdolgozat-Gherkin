# Csoport: 95
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-403_FunctionSelect_multiple_cell_range_00090.html
# Teszt: AOOTest-404_FunctionUse_mouse_pick_up_date_area_00091.html

Feature: Validity dialog cell range selection

Background:
Given the application is launched
And a new spreadsheet document is created
And the 'Validity' dialog is opened via 'Data -> Validity...'
And the 'Criteria' tab is selected
And 'Cell range' is selected from 'Allow'
And the mouse focus is in the 'Value' field
Then the 'Validity-Reference' dialog is presented as a modeless dialog

Scenario Outline: Select cell ranges using mouse drag
Given I click and drag over the target cell range "<range>"
Then a red solid line hover indicator is shown
When I release the left mouse button
Then a blue solid line hover indicator is shown

Examples:
| range |
| $A.$C$12:$E$15 |

Scenario: Select multiple cell ranges sequentially
Given I click and drag over the cell range "$A.$C$12:$E$15"
Then a red solid line hover indicator is shown
When I release the left mouse button
Then a blue solid line hover indicator is shown
And I click and drag over the cell range "$A.$H$8:$I$11"
Then a red solid line hover indicator is shown
When I release the left mouse button
Then a blue solid line hover indicator is shown

Scenario: Validate selection
Given I have selected a cell range
When I switch back to the 'Validity' dialog
And I click 'OK'
Then a message box pops up
