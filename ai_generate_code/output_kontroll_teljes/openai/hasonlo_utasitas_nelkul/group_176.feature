# Csoport: 176
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text Cell Properties Effects

  Background:
    Given a new spreadsheet is created

  Scenario: Overline Color Modification
    When I input texts into a cell
    And I enter the 'Format Cells' dialog then activate the Font Effects tab page
    Then overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list, then click the OK button
    Then the preview in the preview field should update
    And after clicking the OK button, overline color is applied properly
    When I repeat the above step several times with different overline colors
    Then the overline colors should be applied properly
    When I select a cell range covering the previously mentioned cell
    Then the cells are selected
    When I check the overline color in the Text and Cell Properties dialog
    Then overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list, then click the OK button
    Then the preview in the preview field should update
    And after clicking the OK button, overline color is applied properly
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then applied overline colors should be saved properly

  Scenario: Individual Words Modification
    When I input some words into a cell
    And I enter the 'Format Cells' dialog then activate the Effects tab page
    Then the Individual words check box is enabled when any of Overlining, Strikethrough or Underlining is not blank nor '(Without)'
    When I select an option from the overlining/strikethrough/underlining list, then check Individual words, and click the OK button
    Then the preview in the preview field should update 
    And Overline/Strikethrough/Underline is properly applied to individual words after clicking the OK button
    When I repeat the above step several times with different overline/strikethrough/underline options
    Then the modifications should be applied properly
    When I select a cell range covering the previously mentioned cell
    Then the cells are selected
    When I check in the Text and Cell Properties dialog
    Then the Individual words check box is enabled when any of Overlining, Strikethrough or Underlining is not blank nor '(Without)'
    When I select an option from the overlining/strikethrough/underlining list, then check Individual words, and click the OK button
    Then the preview in the preview field should update
    And Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then applied overline/strikethrough/underline (with individual words on) should be saved properly
