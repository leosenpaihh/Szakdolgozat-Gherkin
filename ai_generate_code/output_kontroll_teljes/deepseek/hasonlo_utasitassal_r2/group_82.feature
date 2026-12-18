# Csoport: 82
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Text and Cell Properties Alignment

Background:
Given a new spreadsheet is created
And the Format Cells dialog is opened on the Alignment tab

Scenario Outline: Shrink to fit cell size checkbox behavior in single cell selection
Given a cell with text that cannot display completely in one cell is selected
When the Shrink to fit cell size checkbox is clicked several times
Then the Shrink to fit cell size state changes between "<initialState>" and "<toggledState>"
When the Shrink to fit cell size is set to "<finalState>" and OK is clicked
Then the text in the selected cell displays properly

Examples:
| initialState | toggledState | finalState |
| Unchecked    | Checked      | Checked    |

Scenario: Shrink to fit cell size in mixed state selection
Given a cell range covering cells with different Shrink to fit cell size states is selected
When the Shrink to fit cell size checkbox is checked in the dialog
Then the Shrink to fit cell size state is "Don't care" if there are multiple states in the selected cells

Scenario: Shrink to fit cell size checkbox cycles through all states
Given a cell range covering cells with different Shrink to fit cell size states is selected
When the Shrink to fit cell size checkbox is clicked several times
Then the Shrink to fit cell size state changes among "Checked", "Unchecked" and "Don't care"

Scenario: Shrink to fit cell size set to Don't care preserves original states
Given a cell range covering cells with different Shrink to fit cell size states is selected
When the Shrink to fit cell size is set to "Don't care" and OK is clicked
Then cells in the selected range keep their original states respectively

Scenario: Shrink to fit cell size set to Unchecked removes shrink from all cells
Given a cell range covering cells with different Shrink to fit cell size states is selected
When the Shrink to fit cell size is set to "Unchecked" and OK is clicked
Then no cell in the selected range is shrank

Scenario: Shrink to fit cell size set to Checked applies shrink to all cells
Given a cell range covering cells with different Shrink to fit cell size states is selected
When the Shrink to fit cell size is set to "Checked" and OK is clicked
Then all cells in the selected range are shrank

Scenario Outline: Undo and redo of Shrink to fit cell size changes
Given Shrink to fit cell size has been modified
When undo is performed several times
And redo is performed several times
Then undo and redo perform properly

Scenario: Shrink to fit cell size state persists after save and reopen
Given Shrink to fit cell size has been applied to cells
When the file is saved and closed
And the file is reopened
Then the shrank states are saved properly

Scenario: Enabling Asian language support
Given Show UI elements for East Asian writings is checked in Tools - Options - Language Settings - Languages
And contents are entered into some cells and the cells are selected
When the Format Cells dialog is opened on the Alignment tab
Then the Asian layout mode option is available

Scenario: Vertically stacked checkbox toggles and disables related options
Given contents are entered into some cells and the cells are selected
When the Format Cells dialog is opened on the Alignment tab
And the Vertically stacked checkbox is clicked several times
Then the Vertically stacked state changes between "Checked" and "Unchecked"
And Text degrees and Reference edge are disabled when Vertically stacked is checked

Scenario: Vertically stacked applied to cells
Given contents are entered into some cells and the cells are selected
When the Vertically stacked checkbox is checked and OK is clicked
Then the texts in the selected cells are vertically stacked

Scenario: Asian layout mode checkbox toggles
Given cells with contents are selected
And the Format Cells dialog is opened on the Alignment tab
When the Asian layout mode checkbox is clicked several times
Then the Asian layout mode state changes between "Checked" and "Unchecked"

Scenario: Asian layout mode applied to cells
Given cells with contents are selected
And the Format Cells dialog is opened on the Alignment tab
When the Asian layout mode checkbox is checked and OK is clicked
Then the texts in the selected cells display properly

Scenario: Asian layout mode in mixed state selection shows Don't care
Given a cell range covering cells with different Asian layout mode states is selected
When the Format Cells dialog is opened on the Alignment tab
Then the Asian layout mode state is "Don't care" if there are multiple states in the selected cells

Scenario: Asian layout mode checkbox cycles through all states
Given a cell range covering cells with different Asian layout mode states is selected
When the Asian layout mode checkbox is clicked several times
Then the Asian layout mode state changes among "Checked", "Unchecked" and "Don't care"

Scenario: Asian layout mode set to Don't care preserves original states
Given a cell range covering cells with different Asian layout mode states is selected
When the Asian layout mode is set to "Don't care" and OK is clicked
Then cells in the selected range keep their original states respectively

Scenario: Vertically stacked set to Unchecked removes vertical stacking from all cells
Given a cell range covering cells with different Vertically stacked states is selected
When the Vertically stacked is set to "Unchecked" and OK is clicked
Then no cell in the selected range is in Asian layout mode

Scenario: Vertically stacked set to Checked applies vertical stacking to all cells
Given a cell range covering cells with different Vertically stacked states is selected
When the Vertically stacked is set to "Checked" and OK is clicked
Then all cells in the selected range are in Asian layout mode

Scenario: Undo and redo of Vertically stacked changes
Given Vertically stacked states have been modified
When undo is performed several times
And redo is performed several times
Then undo and redo perform properly

Scenario: Vertically stacked state persists after save and reopen
Given Vertically stacked has been applied to cells
When the file is saved and closed
And the file is reopened
Then the Vertically stacked states are saved properly
