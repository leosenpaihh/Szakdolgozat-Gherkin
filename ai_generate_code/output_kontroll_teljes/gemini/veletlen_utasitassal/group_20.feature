# Csoport: 20
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: Apache OpenOffice Document Compatibility and Functional Testing

Scenario: Verify OOXML MS Excel cell style number support
Given I have an Apache OpenOffice account
When I open the sample document MS2007FFCSC_CellStyle_Number.xlsx in MS Excel 2007
And I open the same document in AOO Calc
Then the number attributes display the same in both MS Excel and AOO Calc

Scenario: Verify empty Table of Contents settings and format compatibility
Given I have the TOC sample file
When I open the sample file in AOO
Then the TOC in AOO matches the MS Word 2003 TOC
When I save the file as DOC format and reopen it in AOO
Then the TOC result is consistent
When I reopen the saved DOC file in MS Word 2003
Then the TOC displays correctly
When I open the original sample file in AOO Writer and save it as ODT
Then the TOC remains the same as in MS Word 2003 after reopening

Scenario: Verify OOXML MS Word character style border support
Given I have an Apache OpenOffice account
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
And I open the same document in AOO Writer
Then the character styles display the same in both MS Word and AOO Writer

Scenario: Verify cell comments for merged cells
Given a new spreadsheet
When I merge some cells
And I create a cell comment for the merged cell
Then the cell comment should be created properly
When I split the merged cell
Then the cell comment should move to the first cell in the original range
When I perform undo and redo operations
Then the actions should perform properly
When I save and close the file
And I re-open the file
Then the file should be saved properly
