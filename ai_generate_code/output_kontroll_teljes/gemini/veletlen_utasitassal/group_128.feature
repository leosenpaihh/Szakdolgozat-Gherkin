# Csoport: 128
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html

Feature: Cell Properties and Document Compatibility

Scenario Outline: Verify text cell properties effects on individual words
  Given a new spreadsheet
  And some words are entered into a cell
  When I select the cell
  And I open the Format Cells dialog and navigate to the Effects tab
  Then the Individual words check box is enabled if <effect> is not blank or (Without)
  When I select <effect> and check Individual words
  And I click the OK button
  Then the <effect> is properly applied to the individual words in the cell
  When I select a cell range covering the cell
  And I open the Format Cells dialog
  Then the Individual words check box is enabled if <effect> is not blank or (Without)
  When I select <effect> and check Individual words
  And I click the OK button
  Then the <effect> is properly applied to all selected cells
  When I perform undo and redo
  Then undo and redo perform properly
  When I save and close the file
  And I re-open the file
  Then the cell properties are saved properly

Examples:
  | effect         |
  | Overlining     |
  | Strikethrough  |
  | Underlining    |

Scenario: Verify OOXML MS Word DropDownFormField support
  Given a sample document FFCMS2007FFCSW_Comments_Macro.docx
  When I open the document in AOO Writer
  Then it can be opened successfully
  And the comments for macro display and act the same as in MS Word 2007
