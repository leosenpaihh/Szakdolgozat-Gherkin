# Cluster: 176
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
Feature: Apply and modify text cell properties effects overline color

  Scenario: Verify overline color effects can be applied and modified properly
    Given New a spreadsheet
    Then New spreadsheet is created
    When Input texts into a cell, then select the cell
    And Enter 'Format Cells' dialog then active Font Effects tab page
    Then Overline color is disable when overlining is '(Without)' or blank
    When Select an option from overlining list
    Then Overline color is enabled, and 'Automatic' is selected by default
    When Select a color from overline color list, then click OK button
    Then Preview in preview field should update, and after click OK button, overline color is applied properly
    When Repeat steps 3 and 5 several times, try different overline colors
    Then Ditto
    When Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    When Check overline color in Text and Cell Properties dialog
    Then Overline color is disable when overlining is '(Without)' or blank
    When Select an option from overlining list
    Then Overline color is enabled, and 'Automatic' is selected by default
    When Select a color from overline color list, then click OK button
    Then Preview in preview field should update, and after click OK button, overline color is applied properly
    When Undo several times, then redo several times
    Then Undo and redo should perform properly
    When Save and close file
    And Re-open the file and check
    Then Applied overline colors should be saved properly

# Source: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
Feature: Verify text cell properties effects individual words

  Scenario: Apply and verify individual words effects on text cell properties
    Given a new spreadsheet is created
    When I input some words into a cell and select the cell
    And I open the Format Cells dialog and activate the Effects tab page
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor "(Without)", otherwise it is disabled
    When I select an option from the overlining/strikethrough/underlining list, check Individual words, and click OK
    Then the preview field updates and Overline/Strikethrough/Underline is properly applied with individual words on
    When I repeat the previous steps several times with different overline/strikethrough/underline options
    Then the same behavior is observed each time
    When I select a cell range covering the previously mentioned cell
    Then the cells are selected
    When I check the Text and Cell Properties dialog
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor "(Without)", otherwise it is disabled
    When I select an option from the overlining/strikethrough/underlining list, check Individual words, and click OK
    Then the preview field updates and Overline/Strikethrough/Underline is properly applied to all selected cells with individual words on
    When I undo several times and redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file and check
    Then the applied overline/strikethrough/underline with individual words on is saved properly

