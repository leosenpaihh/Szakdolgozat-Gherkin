# Cluster: 176
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Extend Text Cell Properties Effects

  Background: 
    Given a new spreadsheet is created

  Scenario Outline: Verify overline color effects on text cell properties
    When I input texts into a cell and select the cell
    And I enter 'Format Cells' dialog and activate the Font Effects tab page
    Then overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list and click OK button
    Then preview in the preview field should update, and overline color should be applied properly
    And I repeat steps 3 and 5 several times, trying different overline colors
    When I select a cell range that covers the initial cell
    Then cells are selected
    When I check overline color in Text and Cell Properties dialog
    Then overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list and click OK button
    Then preview in the preview field should update, and overline color should be applied properly
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then applied overline colors should be saved properly

  Scenario Outline: Verify individual words effects on text cell properties
    When I input some words into a cell and select the cell
    And I enter 'Format Cells' dialog and activate the Effects tab page
    Then individual words checkbox is enabled when any Overlining, Strikethrough, or Underlining is not blank nor '(Without)'
    When I select an option from the overlining/strikethrough/underlining list, check on Individual words, and click OK button
    Then preview in the preview field should update, and Overline/Strikethrough/Underline is properly applied with individual words on
    And I repeat steps 3 and 4 several times, trying different overline/strikethrough/underline options
    When I select a cell range that covers the initial cell
    Then cells are selected
    When I check in Text and Cell Properties dialog
    Then individual words checkbox is enabled when any Overlining, Strikethrough, or Underlining is not blank nor '(Without)'
    When I select an option from the overlining/strikethrough/underlining list, check on Individual words, and click OK button
    Then preview in the preview field should update, and Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then applied overline/strikethrough/underline (with individual words on) should be saved properly