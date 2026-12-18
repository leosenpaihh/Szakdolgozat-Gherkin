# Csoport: 82
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Text and Cell Properties Alignment

Background:
Given a new spreadsheet is created

Scenario Outline: Verify Shrink to fit cell size alignment properties
Given I input text into a cell that cannot display completely
And I select the cell
And I open the Format Cells dialog at the Alignment tab
When I click on Shrink to fit cell size <click_count> times
Then the state of Shrink to fit cell size changes between <expected_states>
And I set Shrink to fit cell size to <final_state>
And I click OK
Then the cell should display as <display_result>

Examples:
| click_count | expected_states | final_state | display_result |
| several | Checked and Unchecked | Checked | properly |
| several | Checked, Unchecked and Don't care | Unchecked | not shrank |
| several | Checked, Unchecked and Don't care | Checked | shrank |

Scenario: Verify Shrink to fit cell size persistence
Given I select a range of cells
When I set different Shrink to fit cell size states
And I save and close the file
And I re-open the file
Then the shrank states should be saved properly

Scenario Outline: Verify Asian layout mode alignment properties
Given I enable Asian language support in Preferences
And I input contents into cells and select them
And I open the Format Cells dialog at the Alignment tab
When I click on Vertically stacked <click_count> times
Then the state of Vertically stacked changes between Checked and Unchecked
And Text degrees and Reference edge are <edge_state> when Vertically stacked is Checked
When I set Vertically stacked to <stacked_state>
And I click OK
Then the texts in cells should be <display_result>

Examples:
| click_count | edge_state | stacked_state | display_result |
| several | disabled | Checked | vertically stacked |
| several | enabled | Unchecked | not in Asian layout mode |

Scenario: Verify Asian layout mode states in cell ranges
Given I select multiple cells with mixed Asian layout mode states
When I open the Format Cells dialog at the Alignment tab
Then the state of Asian layout mode is Don't care
When I click on Asian layout mode several times
Then the state changes among Checked, Unchecked and Don't care
When I set Asian layout mode as Don't care and click OK
Then cells in selected range should keep their original states respectively
