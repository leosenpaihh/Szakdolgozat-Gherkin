# Csoport: 128
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Extend Text and Cell Properties Effects for Individual Words

  Scenario: Apply and modify overlining, strikethrough, and underlining effects on individual words
    Given a new spreadsheet is created
    When the user inputs some words into a cell and selects the cell
    And the user enters the Format Cells dialog and activates the Effects tab page
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)", otherwise it is disabled
    When the user selects an option from the overlining/strikethrough/underlining list, checks Individual words, and clicks OK
    Then the preview field updates and Overline/Strikethrough/Underline is properly applied with individual words on
    When the user repeats selecting different overline/strikethrough/underline options several times
    Then the same behavior is observed each time
    When the user selects a cell range covering the cell mentioned above
    Then the cells are selected
    And in the Text and Cell Properties dialog, the Individual words checkbox is enabled when any of Overlining, Strikethrough, or Underlining is not blank nor "(Without)", otherwise it is disabled
    When the user selects an option from the overlining/strikethrough/underlining list, checks Individual words, and clicks OK
    Then the preview field updates and Overline/Strikethrough/Underline is properly applied to all selected cells with individual words on
    When the user undoes several times and redoes several times
    Then undo and redo perform properly
    When the user saves and closes the file
    And re-opens the file and checks
    Then the applied overline/strikethrough/underline with individual words on is saved properly

Feature: OOXML MS Word support for Form DropDownFormField in AOO

  Scenario: Open and verify DropDownFormField functionality between MS Word and AOO Writer
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the comments for macro in both MS Word and AOO Writer
    Then it displays and acts the same between MS Word and AOO Writer
