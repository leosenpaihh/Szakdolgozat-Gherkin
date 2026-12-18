# Csoport: 63
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents functionality in spreadsheet

Background:
Given a new spreadsheet is created

Scenario Outline: Delete specific content types from selected cells
Given I input various contents into cells including <content_types>
And I create cell comments and change properties for these cells
And I insert objects into the sheet
When I select a range covering data and objects
And I choose to delete contents
And I select "<option_to_delete>" and deselect others
And I click OK
Then only "<option_to_delete>" in the selected range are deleted
And other contents and objects are kept
And undo and redo operations perform properly

Examples:
| content_types | option_to_delete |
| normal text, numbers, date, time, formula | Formula |

Scenario: Delete normal contents only
Given I input various contents into cells including normal texts, numbers, date, time, Boolean value, and fraction
And I create cell comments and change properties for these cells
When I select these cells
And I delete contents of selected cells
Then contents in selected cells should be deleted
And cell comments and properties should be kept
And undo and redo operations perform properly
