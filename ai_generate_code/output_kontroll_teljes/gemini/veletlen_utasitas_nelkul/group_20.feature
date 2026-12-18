# Csoport: 20
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: OOXML and AOO Spreadsheet Functionality Testing

Scenario: Check OOXML MS Excel support with feature number in Cell Style
  Given I have access to the sample document MS2007FFCSC_CellStyle_Number.xlsx from the SVN repository
  When I open the document in MS Excel 2007
  And I open the document in AOO
  Then the number attributes and display in AOO should be the same as in MS Excel

Scenario: Verify TOC settings with empty TOC and content
  Given I have a sample document with an empty TOC created in MS Word 2003
  When I start AOO and open the sample file
  Then the TOC in AOO should be the same as in MS Word 2003
  When I save the file as DOC format
  And I close and reopen the new saved DOC file in AOO
  Then the results should be consistent with the original file
  When I reopen the saved DOC file in MS Word 2003
  Then the TOC should display correctly and match the original document
  When I open the original sample file in AOO Writer
  And I save it as ODT format
  And I close and reopen the new saved ODT file in AOO
  Then the TOC in AOO should be the same as in MS Word 2003

Scenario: Check OOXML MS Word support with columns feature
  Given I have access to the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
  When I open the document in MS Word 2007
  And I open the document in AOO
  Then the character styles and display in AOO should be the same as in MS Word

Scenario: Verify cell comment creation for merged cells
  Given I have a new spreadsheet
  When I merge some cells
  And I focus on the merged cell
  And I create a cell comment for it
  Then the cell comment should be created properly
  When I split the merged cell
  Then the merged cell should be properly split and the cell comment should move to the first cell
  When I perform undo and redo several times
  Then the undo and redo actions should perform properly
  When I save and close the file
  And I re-open the file
  Then the file should be saved properly
