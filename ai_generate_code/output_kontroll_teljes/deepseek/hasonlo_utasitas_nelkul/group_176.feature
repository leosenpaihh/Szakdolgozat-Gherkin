# Csoport: 176
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties Effects

Scenario: Apply and modify overline color in text and cell properties
Given a new spreadsheet is created
When texts are input into a cell and the cell is selected
And the Format Cells dialog is opened and the Font Effects tab page is activated
Then overline color is disabled when overlining is '(Without)' or blank
When an option is selected from the overlining list
Then overline color is enabled and 'Automatic' is selected by default
When a color is selected from the overline color list and OK is clicked
Then the preview field updates and the overline color is applied properly
When steps 3 and 5 are repeated several times with different overline colors
Then the same results occur
When a cell range covering the cell is selected
Then the cells are selected
When overline color is checked in the Text and Cell Properties dialog
Then overline color is disabled when overlining is '(Without)' or blank
When an option is selected from the overlining list
Then overline color is enabled and 'Automatic' is selected by default
When a color is selected from the overline color list and OK is clicked
Then the preview field updates and the overline color is applied properly
When undo is performed several times and redo is performed several times
Then undo and redo perform properly
When the file is saved and closed
And the file is re-opened and checked
Then the applied overline colors are saved properly

Scenario: Apply and modify individual words effects
Given a new spreadsheet is created
When some words are input into a cell and the cell is selected
And the Format Cells dialog is opened and the Effects tab page is activated
Then the Individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise Individual words is disabled
When an option is selected from the overlining/strikethrough/underlining list, Individual words is checked, and OK is clicked
Then the preview field updates and Overline/Strikethrough/Underline is properly applied to individual words after OK is clicked
When steps 3 and 4 are repeated several times with different overline/strikethrough/underline options
Then the same results occur
When a cell range covering the cell is selected
Then the cells are selected
When the Text and Cell Properties dialog is checked
Then the Individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise Individual words is disabled
When an option is selected from the overlining/strikethrough/underlining list, Individual words is checked, and OK is clicked
Then the preview field updates and Overline/Strikethrough/Underline is properly applied to all selected cells with individual words on
When undo is performed several times and redo is performed several times
Then undo and redo perform properly
When the file is saved and closed
And the file is re-opened and checked
Then the applied overline/strikethrough/underline with individual words on is saved properly
