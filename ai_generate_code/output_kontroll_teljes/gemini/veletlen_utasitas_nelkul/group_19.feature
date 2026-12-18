# Csoport: 19
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Cell locking and formatting functionality

Scenario: Cell will not lock after switching from validity cell to source cell
Given I open the sample file
When I select a value for Cell F19 on sheet1
And I select cell F14
And I try to enter the edit mode
Then the cells in sheet1 should be editable
And I repeat the process several times to confirm cells remain editable

Scenario Outline: Verify text cell properties overline color application
Given I have a new spreadsheet
When I input texts into a cell and select the cell
And I enter the Format Cells dialog and activate the Font Effects tab page
And I select <overline_style> from overlining list
Then the overline color should be enabled and <default_color> selected by default
When I select <color> from overline color list and click OK button
Then the overline color should be applied properly
And I repeat the steps with different colors
And I select a cell range covering the cell
And I check the overline color in the Text and Cell Properties dialog
And I perform undo and redo operations
And I save and close the file
And I re-open the file
Then the applied overline colors should be saved properly

Examples:
| overline_style | default_color | color |
| Single | Automatic | Red |
| Double | Automatic | Blue |

Scenario: Insert TOC with default settings
Given I have a new text document
When I input two paragraphs
And I assign the first paragraph to Heading 1 style
And I assign the second paragraph to Heading 2 style
And I click Insert then Index and Tables then Indexes and Tables
And I click the OK button
Then a default Index and Table should be inserted correctly
