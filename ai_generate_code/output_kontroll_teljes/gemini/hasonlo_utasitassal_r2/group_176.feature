# Csoport: 176
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties - Effects

Background:
Given a new spreadsheet is created

Scenario Outline: Verify overline color application in cell properties
Given input texts into a cell and select it
When I enter the Format Cells dialog and activate the Font Effects tab
Then overline color is disabled when overlining is (Without) or blank
When I select <option> from overlining list
Then overline color is enabled and Automatic is selected by default
When I select <color> from overline color list and click OK
Then the preview updates and the overline color is applied properly
When I select a cell range covering the previous cell
And I check the overline color in the Text and Cell Properties dialog
Then overline color is disabled when overlining is (Without) or blank
When I select <option> from overlining list
And I select <color> from overline color list and click OK
Then the overline color is applied properly
When I undo and redo several times
And I save and close the file
Then the file re-opens with applied overline colors saved properly

Examples:
| option | color |
| Single | Red |
| Double | Blue |

Scenario Outline: Verify individual words effect for overlining, strikethrough, and underlining
Given I input words into a cell and select it
When I enter the Format Cells dialog and activate the Effects tab
Then individual words checkbox is <state> when any of Overlining Strikethrough and Underlining is not blank or (Without)
When I select <effect_type> option <style> and check Individual words then click OK
Then the preview updates and <effect_type> is applied to individual words properly
When I select a cell range covering the cell
And I check in the Text and Cell Properties dialog
Then individual words checkbox is <state>
When I select <effect_type> option <style> and check Individual words then click OK
Then <effect_type> is applied to all selected cells with individual words on
When I undo and redo several times
And I save and close the file
Then the file re-opens with effects saved properly

Examples:
| effect_type   | style  | state   |
| Overlining    | Single | enabled |
| Strikethrough | Single | enabled |
| Underlining   | Single | enabled |
