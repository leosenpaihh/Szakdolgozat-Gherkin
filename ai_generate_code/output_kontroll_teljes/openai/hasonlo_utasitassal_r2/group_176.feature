# Csoport: 176
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Cell Properties Effects

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify overline color effects on cell properties
    When input texts into a cell and select the cell
    And enter 'Format Cells' dialog then activate Font Effects tab page
    Then overline color is disabled when overlining is '(Without)' or blank
    When select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When select a color from overline color list and click OK button
    Then preview in the preview field should update
    And overline color is applied properly
    When repeat steps 3 and 5 several times with different overline colors
    Then the overline color should be applied properly
    When select a cell range covering the selected cell
    Then cells are selected
    When check overline color in Text and Cell Properties dialog
    Then overline color is disabled when overlining is '(Without)' or blank
    When select an option from overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When select a color from overline color list and click OK button
    Then preview in the preview field should update
    And overline color is applied properly
    When undo several times and redo several times
    Then undo and redo should perform properly
    When save and close the file
    When re-open the file and check
    Then applied overline colors should be saved properly

  Examples:
    | Scenario           |
    | Overline color     |

  Scenario Outline: Verify individual words effects on cell properties
    When input some words into a cell and select the cell
    And enter 'Format Cells' dialog then activate Effects tab page
    Then individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise individual words is disabled
    When select an option from overlining/strikethrough/underlining list, check on Individual words, and click OK button
    Then preview in the preview field should update
    And Overline/Strikethrough/Underline is properly applied with individual words after clicking OK button
    When repeat steps 3 and 4 several times with different overline/strikethrough/underline options
    Then the effects should be applied properly
    When select a cell range covering the selected cell
    Then cells are selected
    When check in Text and Cell Properties dialog
    Then individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise individual words is disabled
    When select an option from overlining/strikethrough/underline list, check on Individual words, and click OK button
    Then preview in the preview field should update
    And Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on
    When undo several times and redo several times
    Then undo and redo should perform properly
    When save and close the file
    When re-open the file and check
    Then applied overline/strikethrough/underline (with individual words on) should be saved properly

  Examples:
    | Scenario          |
    | Individual words  |
