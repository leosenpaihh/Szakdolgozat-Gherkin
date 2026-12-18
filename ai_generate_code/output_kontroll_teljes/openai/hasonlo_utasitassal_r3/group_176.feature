# Csoport: 176
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text Cell Properties Effects

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify overline color effects
    When input texts into a cell and select the cell
    And enter 'Format Cells' dialog then activate Font Effects tab page
    Then Overline color is disabled when overlining is '(Without)' or blank
    When select an option from overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When select a color from overline color list and click OK button
    Then preview in preview field should update and overline color is applied properly
    And repeat several times with different overline colors
    When select a cell range covering the original cell
    Then check overline color in Text and Cell Properties dialog
    And overline color is disabled when overlining is '(Without)' or blank
    When select an option from overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When select a color from overline color list and click OK button
    Then preview in preview field should update and overline color is applied properly
    When undo several times and redo several times
    Then undo and redo should perform properly
    When save and close file
    And re-open the file
    Then applied overline colors should be saved properly

  Scenario Outline: Verify individual words effects
    When input some words into a cell and select the cell
    And enter 'Format Cells' dialog then activate Effects tab page
    Then individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor '(Without)', otherwise it is disabled
    When select an option from overlining/strikethrough/underlining list, check Individual words, and click OK button
    Then preview in preview field should update and Overline/Strikethrough/Underline is properly applied with individual words on after click OK button
    And repeat several times with different overline/strikethrough/underline options
    When select a cell range covering the original cell
    Then check in Text and Cell Properties dialog
    And individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor '(Without)', otherwise it is disabled
    When select an option from overlining/strikethrough/underlining list, check Individual words, and click OK button
    Then preview in preview field should update and Overline/Strikethrough/Underline is properly applied to all selected cells with individual words on
    When undo several times and redo several times
    Then undo and redo should perform properly
    When save and close file
    And re-open the file
    Then applied overline/strikethrough/underline (with individual words on) should be saved properly
