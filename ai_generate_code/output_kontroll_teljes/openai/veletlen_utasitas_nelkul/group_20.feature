# Csoport: 20
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: OOXML Support Tests

  Background:
    Given I have an apache.org account to get sample documents

  Scenario: Check OOXML (MS Excel) support with feature number in Cell Style, in AOO
    When I open the sample document MS2007FFCSC_CellStyle_Number.xlsx in MS Excel 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the number attributes in step 1 and step 2
    Then it displays same between MS Excel and AOO Calc

  Scenario: Check TOC settings with an empty TOC and content
    When I start AOO and open the sample file
    Then sample file was opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then save as successfully
    When I close the new saved DOC file
    And I repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then TOC displays well, same as original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Check OOXML (MS Word) support with feature Columns (left), in AOO
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the following character styles in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Verify cell comments creation for merged cell
    When I create a new spreadsheet
    Then new spreadsheet is created
    When I merge some cells
    Then selected cells should be merged properly
    When I focus on the merged cell and create a cell comment for it
    Then cell comment should be created properly
    When I split the merged cell
    Then the merged cell should be properly split
    And the cell comment moves to the first cell in original cell range
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    When I reopen the file
    Then file should be saved properly
