# Csoport: 82
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Cell properties alignment features

Background:
Given a new spreadsheet is created

Scenario Outline: Verify shrink to fit cell size functionality
Given I input text into a cell such that it does not display completely
When I enter the Format Cells dialog and activate the Alignment tab
And I toggle the Shrink to fit cell size state as <initial_state>
And I set the Shrink to fit cell size to <target_state>
And I click OK
Then the cells in the selection should reflect the <expected_result>
And undo and redo operations should perform properly
And the shrink state should be preserved after saving and reopening

Examples:
| initial_state | target_state | expected_result |
| Unchecked | Checked | text displays properly |
| Checked | Unchecked | no cells are shrank |
| Unchecked | Don't care | cells keep their original state |

Scenario Outline: Verify Asian layout mode functionality
Given I enable UI elements for East Asian writings in Language Settings
And I input contents into cells
When I enter the Format Cells dialog and activate the Alignment tab
And I set Vertically stacked to <vertical_state>
And I set Asian layout mode to <layout_state>
And I click OK
Then the cells in the selection should reflect the <expected_result>
And undo and redo operations should perform properly
And the layout states should be preserved after saving and reopening

Examples:
| vertical_state | layout_state | expected_result |
| Checked | Checked | texts are vertically stacked and in Asian layout mode |
| Unchecked | Unchecked | none of the cells are in Asian layout mode |
| Checked | Don't care | cells keep their original state |
