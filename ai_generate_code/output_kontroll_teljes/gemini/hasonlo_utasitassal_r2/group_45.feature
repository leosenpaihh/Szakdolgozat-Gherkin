# Csoport: 45
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-280_Extend_Text__Cell_Properties_Effects_Strikethrough.html
# Teszt: AOOTest-718_Extend_Text__Cell_Properties_Alignment_Horizontal.html
# Teszt: AOOTest-720_Extend_Text__Cell_Properties_Alignment_Text_direction.html

Feature: Text and Cell Properties Management

Background:
Given a new spreadsheet is created

Scenario Outline: Verify text and cell properties application and modification
Given input data into a cell and select the cell
When I enter the Format Cells or Text and Cell Properties dialog
And I active the <tab_name> tab page
And I select an option from <property_list> list
And I click the OK button
Then the <expected_result> should be applied
And I repeat the selection process with different options for validation
And I select a cell range covering the cell
Then the <property_field> should be blank if multiple options exist in the range
When I select an option from <property_list> and click OK
Then the <property_field> should be applied to all selected cells
And undo and redo operations should perform properly
And I save and close the file
And I re-open the file and verify the properties are saved properly

Examples:
| tab_name | property_list | expected_result | property_field |
| Alignment | reference edge | rotated texts | reference edge |
| Font Effects | strikethrough | strikethrough | strikethrough |
| Alignment | Horizontal | horizontal alignment | horizontal alignment |
| Alignment | Text direction | text direction | text direction |

Scenario: Verify text rotation with reference edge
Given input texts into a cell and select the cell
When I enter Format Cells dialog and active Alignment tab
And I select an option of reference edge and click OK
And I change text degrees via sidebar or dialog
Then texts should be rotated properly
And I repeat the process several times to ensure consistency
