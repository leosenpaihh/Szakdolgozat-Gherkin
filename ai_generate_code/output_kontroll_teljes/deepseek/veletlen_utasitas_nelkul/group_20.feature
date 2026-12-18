# Csoport: 20
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: OOXML Cell Style Number Support
  Scenario: Check OOXML MS Excel support with number feature in Cell Style in AOO
    Given the sample document MS2007FFCSC_CellStyle_Number.xlsx from svn is opened in MS Excel 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the number attributes in step 1 and step 2 are checked
    And it displays the same between MS Excel and AOO Calc

Feature: TOC Settings Empty TOC and Content
  Scenario: Check TOC settings with empty TOC and content
    Given a new document is created in MS Word 2003 without any outline text and an empty TOC is inserted
    And the sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file was opened successfully
    When the TOC in first page is checked and compared with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When it is saved as DOC format
    Then save as successfully
    When the new saved DOC file is closed and step 1 and 2 are repeated for the new saved DOC file in AOO
    Then same result as corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file was opened successfully
    When it is saved as ODT format and the new saved ODT file is closed and reopened in AOO
    Then TOC in AOO is same as that in MS Word 2003

Feature: OOXML Columns Left Support
  Scenario: Check OOXML MS Word support with feature Columns left in AOO
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles in step 1 and step 2 are checked
    And it displays the same between MS Word and AOO Writer

Feature: Cell Comments Create For Merged Cell
  Scenario: Verify that cell comments can be created modified hid shown deleted properly for merged cell
    Given a new spreadsheet is created
    Then new spreadsheet is created
    When some cells are merged
    Then selected cells should be merged properly
    When focus is on the merged cell and a cell comment is created for it
    Then cell comment should be created properly
    When the merged cell is split
    Then the merged cell should be properly split and cell comment moves to the first cell in original cell range
    When undo several times and redo several times
    Then undo and redo should perform properly
    When the file is saved and closed
    Then the file is saved
    When the file is re-opened
    Then file should be saved properly
