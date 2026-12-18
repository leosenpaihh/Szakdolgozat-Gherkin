# Csoport: 128
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Text Cell Properties Effects on Individual Words

  Background:
    Given a new spreadsheet

  Scenario: Apply and modify text cell properties on individual words
    When input some words into a cell, then select the cell
    And enter 'Format Cells' dialog then activate Effects tab page
    Then the individual words checkbox should be enabled when any of Overlining, Strikethrough or Underlining is not blank nor '(Without)', otherwise individual words is disabled
    When select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button
    Then the preview in the preview field should update and Overline/Strikethrough/Underline should be properly applied to individual words after clicking OK button
    When repeat the previous steps several times with different overline/strikethrough/underline options
    Then the effects should remain consistent
    When select a cell range which covers the cell mentioned previously
    Then the cells should be selected
    When check in Text and Cell Properties dialog
    Then the individual words checkbox should be enabled when any of Overlining, Strikethrough or Underlining is not blank nor '(Without)', otherwise individual words is disabled
    When select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button
    Then the preview in the preview field should update, and after clicking OK button, Overline/Strikethrough/Underline should be properly applied to all selected cells with individual words on
    When undo several times, then redo several times
    Then undo and redo should perform properly
    When save and close the file
    And reopen the file
    Then applied overline/strikethrough/underline (with individual words on) should be saved properly


Feature: OOXML MS Word Support with DropDownFormField Feature

  Scenario: Check OOXML support with Form DropDownFormField
    Given open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    When open it in AOO
    Then it can be opened successfully
    When check the comments for macro in both step 1 and step 2 
    Then it should display and act the same between MS Word and AOO Writer
