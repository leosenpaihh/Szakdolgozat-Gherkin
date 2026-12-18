# Csoport: 81
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
# Teszt: AOOTest-650_Writer_Chart_Title_Format_DLG_FontEffects.html

Feature: Format Cells and Chart Title in Spreadsheet and Writer

  Background:
    Given a new spreadsheet document
    And a new text document

  Scenario: Verify number format codes application in spreadsheet
    When I enter a decimal into one cell, then select the cell
    Then I enter 'Format Cells' dialog and activate the Numbers tab
    And the category should be General as default, and the format code field is disabled
    When I change the category
    Then the category is changed, default format in format list is selected, and related format code displays in the Format code field
    When I enter my format code (display number using native characters) into the Format code field
    Then the customized format code is entered, and the preview in the preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one and click the Add button
    Then the new format is added into the format list of the related category
    When I click the OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur
    When I enter a decimal into one cell, then select the cell
    When I apply a customized format via dialog
    Then the specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same results should occur
    When I undo several times, then redo several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario: Verify chart title format in Writer
    When I create a chart with any type in the newly created document
    And I choose item via Main Menu -> Insert -> Titles...
    Then the dialog 'Titles' shows up correctly
    When I input 'This case' in the input field 'Y axis'
    And I press the push button 'OK'
    Then the dialog closes correctly
    When I pick up the newly created title and right click on it
    Then the context menu shows up correctly
    When I choose item 'Format Title...'
    Then the dialog 'Y Axis Title' shows up correctly
    When I switch to tab page 'Font Effects'
    When I select 'Yellow Green 3' in the color picker 'Font Color'
    When I select 'Dash' in the list box 'Overlining'
    Then the color picker 'Overline color' should be enabled
    When I select 'Pink 3' in the color picker 'Overline Color'
    When I select 'Bold' in the list box 'Strike through'
    When I select 'Long Dash' in the list box 'Underlining'
    Then the color picker 'Underline color' should be enabled
    When I select 'Purple' in the color picker 'Underline color'
    When I press the push button 'Reset'
    Then all the modifications made in steps 9-14 were disabled
    When I repeat steps 9-14
    And I press the push button 'OK'
    Then the dialog 'Y Axis Title' closes correctly
    When I choose item via Main Menu -> Format -> Format Selection...
    Then the dialog 'Y Axis Title' should show up correctly
    When I press the push button 'Cancel'
    Then the dialog 'Y Axis Title' closes correctly
