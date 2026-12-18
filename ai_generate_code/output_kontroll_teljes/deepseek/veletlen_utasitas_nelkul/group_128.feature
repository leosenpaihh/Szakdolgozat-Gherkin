# Csoport: 128
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Text and Cell Properties Effects - Individual Words

  Scenario: Apply individual words effects to a cell
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user opens the Format Cells dialog and activates the Effects tab page
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)", otherwise the Individual words checkbox is disabled
    When the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    Then the preview in the preview field updates
    And the Overline/Strikethrough/Underline is properly applied with individual words on after clicking OK

  Scenario: Repeat applying different individual words effects options
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user opens the Format Cells dialog and activates the Effects tab page
    And the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    And the user repeats these steps several times with different overline/strikethrough/underline options
    Then the preview in the preview field updates and the effects are properly applied with individual words on after clicking OK each time

  Scenario: Apply individual words effects to a cell range
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user opens the Format Cells dialog and activates the Effects tab page
    And the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    And the user selects a cell range which covers the previously mentioned cell
    And the user opens the Text and Cell Properties dialog
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)", otherwise the Individual words checkbox is disabled
    When the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    Then the preview in the preview field updates
    And the Overline/Strikethrough/Underline is properly applied to all selected cells with individual words on

  Scenario: Undo and redo individual words effects
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user opens the Format Cells dialog and activates the Effects tab page
    And the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    And the user undoes several times and redoes several times
    Then undo and redo perform properly

  Scenario: Save and reopen individual words effects
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user opens the Format Cells dialog and activates the Effects tab page
    And the user selects an option from the overlining/strikethrough/underlining list
    And the user checks the Individual words checkbox
    And the user clicks the OK button
    And the user saves and closes the file
    And the user re-opens the file
    Then the applied overline/strikethrough/underline with individual words on is saved properly

Feature: OOXML Form DropDownFormField support

  Scenario: Open and verify DropDownFormField document
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is available
    When the user opens the sample document in MS Word 2007
    And the user opens the same document in AOO
    Then it can be opened successfully
    When the user checks the comments for macro in the MS Word step and the AOO Writer step
    Then it displays and acts the same between MS Word and AOO Writer
