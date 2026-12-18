# Csoport: 176
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties Effects

Scenario: Apply and modify overline color in Format Cells dialog
Given a new spreadsheet is created
And texts are entered into a cell and the cell is selected
When the Format Cells dialog is opened and the Font Effects tab is activated
Then overline color is disabled when overlining is "(Without)" or blank
When an option is selected from the overlining list
Then overline color is enabled and "Automatic" is selected by default
When a color is selected from the overline color list and OK is clicked
Then the preview updates and the overline color is applied properly
When steps 3 and 5 are repeated with different overline colors
Then the overline color is applied properly each time
When a cell range covering the cell is selected
And overline color is checked in the Text and Cell Properties dialog
Then overline color is disabled when overlining is "(Without)" or blank
When an option is selected from the overlining list
Then overline color is enabled and "Automatic" is selected by default
When a color is selected from the overline color list and OK is clicked
Then the preview updates and the overline color is applied properly
When undo and redo are performed several times
Then undo and redo perform properly
When the file is saved and closed
And the file is reopened and checked
Then the applied overline colors are saved properly

Scenario: Apply individual words effect to text
Given a new spreadsheet is created
And words are entered into a cell and the cell is selected
When the Format Cells dialog is opened and the Effects tab is activated
Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)"
And otherwise the Individual words checkbox is disabled
When an option is selected from the overlining, strikethrough, or underlining list
And Individual words is checked and OK is clicked
Then the preview updates and the effect is applied properly with individual words on
When steps 3 and 4 are repeated with different options
Then the effect is applied properly each time
When a cell range covering the cell is selected
And the Text and Cell Properties dialog is checked
Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)"
And otherwise the Individual words checkbox is disabled
When an option is selected from the overlining, strikethrough, or underlining list
And Individual words is checked and OK is clicked
Then the preview updates and the effect is applied properly to all selected cells with individual words on
When undo and redo are performed several times
Then undo and redo perform properly
When the file is saved and closed
And the file is reopened and checked
Then the applied effects with individual words on are saved properly
