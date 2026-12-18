# Csoport: 45
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and Cell Properties Management

Background:
Given a new spreadsheet is created

Scenario Outline: Verify cell property modifications
Given I have input data into a cell
And I select the cell
And I open the "Format Cells" dialog to the "<tab>" tab
When I select "<option>" from the "<property_list>" list
And I click the OK button
Then the "<expected_result>" is applied
And I can undo and redo the changes
And the changes are persisted after saving and re-opening the file

Examples:
| tab | property_list | option | expected_result |
| Alignment | reference edge | edge_option | rotated text |
| Font Effects | strikethrough | style | strikethrough applied |
| Alignment | Horizontal | alignment | horizontally aligned text |
| Alignment | Text direction | direction | text direction applied |

Scenario Outline: Verify multi-cell property handling
Given I have a cell range selected containing different "<property_name>" settings
When I open the "Format Cells" dialog to the "<tab>" tab
Then the "<property_name>" field should be blank
When I select a new "<option>" from the "<property_name>" list
And I click the OK button
Then the "<option>" is applied to all selected cells

Examples:
| tab | property_name | option |
| Alignment | reference edge | edge_option |
| Font Effects | strikethrough | style |
| Alignment | Horizontal | alignment |
| Alignment | Text direction | direction |

Scenario: Verify text direction with CTL enabled
Given 'Enable for complex texts layout (CTL)' is checked in Language Settings
And I have input texts into a cell
And I select the cell
When I enter the "Text and Cell Properties" dialog and active "Alignment" tab page
And I select an option from "Text direction"
And I click OK
Then the specific text direction should be applied properly
