# Csoport: 20
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to get sample documents

  Scenario Outline: Check OOXML support with specific features
    When I open the sample document <document> in <application>
    Then it can be opened successfully
    And I check the display of attributes in step 1 and step 2
    Then it displays the same between <application> and AOO <type>

  Examples:
    | document                                                                                               | application      | type   |
    | MS2007FFCSC_CellStyle_Number.xlsx                                                                     | MS Excel 2007    | Calc   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                               | MS Word 2007     | Writer |

  Scenario: Verify cell comments in merged cells
    Given I create a new spreadsheet
    When I merge some cells
    And I focus on the merged cell and create a cell comment for it
    Then the cell comment should be created properly
    When I split the merged cell
    Then the cell comment moves to the first cell in the original cell range
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the file should be saved properly

  Scenario: Check TOC in AOO compared to MS Word 2003
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file was opened successfully
    And I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it should save successfully
    When I close the new saved DOC file and repeat check with the new saved DOC file in AOO
    Then it should have the same result as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
