# Csoport: 128
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Text Cell Properties Effects on Individual Words
  Background:
    Given a new spreadsheet is created
  
  Scenario Outline: Verify cell properties can be applied/modified for individual words
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                   | expected_result                                                                                                                      |
      | Input some words into a cell, then select the cell.                                                    |                                                                                                                                       |
      | Enter 'Format Cells' dialog then active Effects tab page.                                               | Individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise disabled. |
      | Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button. | Preview in preview field should update; Overline/Strikethrough/Underline is properly applied with individual words on after click OK button.  |
      | Repeat steps 3 and 4 several times, try different overline/strikethrough/underline options.            | Ditto.                                                                                                                                |
      | Select a cell range which covers the cell mentioned in step 2.                                          | Cells are selected.                                                                                                                 |
      | Check in Text and Cell Properties dialog.                                                                | Individual words check box is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise disabled. |
      | Select an option from overlining/strikethrough/underlining list, then check on Individual words, and click OK button. | Preview in preview field should update; after click OK button, Overline/Strikethrough/Underline is properly applied to all selected cells, with individual words on. |
      | Undo several times, then redo several times.                                                            | Undo and redo should perform properly.                                                                                               |
      | Save and close file.                                                                                     |                                                                                                                                       |
      | Re-open the file and check.                                                                              | Applied overline/strikethrough/underline (with individual words on) should be saved properly.                                       |

Feature: Check OOXML(MS Word) support with Form DropDownFormField
  Background:
    Given an apache.org account to get sample document

  Scenario Outline: Verify compatibility of DropDownFormField between MS Word and AOO
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                        | expected_result                                                               |
      | Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn in MS Word 2007                      |                                                                               |
      | Open it in AOO                                                                                              | It can be opened successfully                                                |
      | Check the comments for macro in previous steps to see display and usage is the same                          | It displays and acts the same between MS Word and AOO Writer                |
