# Cluster: 176
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
Feature: Text Cell Properties Effects - Overline Color

  Background:
    Given a new spreadsheet is created

  Scenario: Verify overline color functionality in cell properties
    When I input texts into a cell and select the cell
    Then "Format Cells" dialog is opened and Font Effects tab page is active
    And overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list and click OK button
    Then the preview in the preview field should update
    And after clicking OK button, overline color is applied properly
    When I repeat the previous steps several times with different overline colors
    Then the same effects should apply
    When I select a cell range that covers the previously selected cell
    Then the cells are selected
    When I check the overline color in the Text and Cell Properties dialog
    Then overline color is disabled when overlining is '(Without)' or blank
    When I select an option from the overlining list
    Then overline color is enabled, and 'Automatic' is selected by default
    When I select a color from the overline color list and click OK button
    Then the preview in the preview field should update
    And after clicking OK button, overline color is applied properly
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the applied overline colors should be saved properly

# Source: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
Feature: Extend Text Cell Properties Effects on Individual Words

  Background:
    Given a new spreadsheet is created
    And I input some words into a cell, then select the cell

  Scenario: Verify text cell properties can be applied/modified properly for individual words
    When I enter the 'Format Cells' dialog then activate the Effects tab page
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor '(Without)'
    And I select an option from the overlining/strikethrough/underlining list, then check the Individual words, and click the OK button
    Then the preview field should update and Overline/Strikethrough/Underline is properly applied with individual words after clicking the OK button
    And I repeat the previous steps several times, trying different overline/strikethrough/underline options
    And I select a cell range that covers the cell mentioned earlier
    Then in the Text and Cell Properties dialog, the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor '(Without)'
    And I select an option from the overlining/strikethrough/underlining list, then check on Individual words, and click the OK button
    Then the preview field should update, and after clicking the OK button, Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on
    And I undo several times, then redo several times
    Then the undo and redo should perform properly
    And I save and close the file
    When I reopen the file 
    Then the applied overline/strikethrough/underline (with individual words on) should be saved properly

