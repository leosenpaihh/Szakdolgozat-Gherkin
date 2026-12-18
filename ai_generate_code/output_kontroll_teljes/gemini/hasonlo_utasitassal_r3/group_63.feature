# Csoport: 63
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
# Teszt: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html

Feature: Delete Contents functionality in spreadsheet

Background:
Given a new spreadsheet is created

Scenario Outline: Verify Delete Contents for specific data types
Given contents including text, numbers, date, time, and formula are input into cells
And cell comments and properties are applied to cells
And objects are inserted into the sheet
When a range covering input data and objects is selected
And the user deletes contents of selected cells
And the user selects <option> and deselects other options
And clicks the OK button
Then only <expected_deleted_items> in the selected range are deleted
And other contents, objects, and properties remain unchanged
And undo and redo operations perform properly

Examples:
| option  | expected_deleted_items |
| Formula | formulas               |

Scenario: Verify Delete Contents for normal contents
Given contents including text, numbers, date, time, Boolean values, and fractions are input into cells
And cell comments and properties are applied to cells
When all cells with contents are selected
And the user deletes contents of selected cells
Then contents in selected cells are deleted
And cell comments and properties are kept
And undo and redo operations perform properly
