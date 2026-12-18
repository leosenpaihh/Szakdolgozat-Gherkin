# Csoport: 169
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-682_AutoFit_-_Column.html

Feature: AutoFit table operations

Scenario Outline: Optimal row height and equal row distribution
  Given a new text document with a table containing cells with strings of different lengths
  When the row height is changed and the user selects Table > AutoFit > Optimal Row Height
  Then the row height is adjusted to match the contents of the cell
  When the user performs Undo/Redo
  Then the operation succeeds
  When some row heights are changed and those rows are selected
  And the user selects Table > AutoFit > Distribute Rows Equally
  Then the height of the selected rows is adjusted to match the height of the tallest row in the selection
  Examples:
    | action |
    | optimal row height, undo/redo, distribute rows equally |

Scenario Outline: Optimal column width and even column distribution
  Given a new text document with a table containing cells with strings of different lengths
  When the column width is changed and the user selects Table > AutoFit > Optimal Column Width
  Then the column width is adjusted to match the contents of the cell
  When the user performs Undo/Redo
  Then the operation succeeds
  When some column widths are changed and those columns are selected
  And the user selects Table > AutoFit > Distribute Columns Evenly
  Then the width of the selected columns is adjusted to match the width of the widest column in the selection
  And the total width of the table does not exceed the width of the page
  Examples:
    | action |
    | optimal column width, undo/redo, distribute columns evenly |
