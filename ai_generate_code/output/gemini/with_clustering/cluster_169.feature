# Cluster: 169
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table AutoFit functionality

Background:
Given a new text document is created
And a table is created with data of varying lengths in the cells

Scenario: Optimal AutoFit for rows and columns
When I change the row height
And I select Table > AutoFit > Optimal Row Height
Then the row height is adjusted to match the contents of the cell
When I change the column width
And I select Table > AutoFit > Optimal Column Width
Then the column width is adjusted to match the contents of the cell

Scenario Outline: Distribute rows and columns
When I change the <dimension> of multiple <unit>
And I select them
And I select Table > AutoFit > <menu_option>
Then the <dimension> of the selected <unit> are adjusted to match the <measurement>

Examples:
| dimension | unit    | menu_option              | measurement              |
| height    | rows    | Distribute Rows Equally  | height of the tallest    |
| width     | columns | Distribute Columns Evenly | width of the widest      |

Scenario: Undo and Redo operations
When I perform an Undo operation
Then the action is reverted successfully
When I perform a Redo operation
Then the action is reapplied successfully