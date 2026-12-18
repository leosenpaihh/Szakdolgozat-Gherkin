# Csoport: 176
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties - Effects

Background:
Given a new spreadsheet is created

Scenario Outline: Verify overline color application in cell properties
Given input texts into a cell and select the cell
When I enter the Format Cells dialog and activate the Font Effects tab
Then overline color is disabled when overlining is "<initial_state>"
When I select an option "<overlining_style>" from the overlining list
Then overline color is enabled and Automatic is selected by default
When I select a color "<color>" and click OK
Then the preview field updates and the overline color is applied
And the applied color is saved after closing and reopening the file

Examples:
| initial_state | overlining_style | color |
| (Without) | Single | Red |
| blank | Double | Blue |

Scenario: Verify individual words effect in cell properties
Given input words into a cell and select the cell
When I enter the Format Cells dialog and activate the Effects tab
Then the Individual words check box is enabled only when Overlining, Strikethrough, or Underlining is selected
When I select an option "<style>" and check Individual words
And I click OK
Then the effect is applied to individual words
And the state is preserved after undo/redo and file reload

Examples:
| style |
| Single Overline |
| Single Strikethrough |
| Single Underline |
