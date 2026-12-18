# Csoport: 20
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-267_Extend_Cell_Cell_Comments_Create_For_merged_cell.html

Feature: OOXML and document format support in AOO

  Scenario Outline: Check OOXML support for cell style number in AOO Calc
    Given the sample document <document> from <source>
    When the document is opened in MS Excel 2007
    And the document is opened in AOO Calc
    Then the document can be opened successfully in AOO Calc
    And the number attributes display the same between MS Excel and AOO Calc

    Examples:
      | document                                   | source                                                                                          |
      | MS2007FFCSC_CellStyle_Number.xlsx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/       |

  Scenario Outline: Check TOC settings with empty TOC and content in AOO Writer
    Given a document with an empty TOC created in MS Word 2003 without outline text
    When AOO opens the sample file
    Then the sample file is opened successfully
    And the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the saved DOC file is closed and reopened in AOO
    Then the same result as corresponding steps is shown
    When the saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format
    And the saved ODT file is closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | document |
      | sample   |

  Scenario Outline: Check OOXML support for columns left in AOO Writer
    Given the sample document <document> from <source>
    When the document is opened in MS Word 2007
    And the document is opened in AOO Writer
    Then the document can be opened successfully in AOO Writer
    And the character styles display the same between MS Word and AOO Writer

    Examples:
      | document                                                    | source                                                                                                    |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ |

  Scenario Outline: Create, modify, hide, show and delete cell comments for merged cell
    Given a new spreadsheet is created
    When some cells are merged
    Then the selected cells are merged properly
    When focus is on the merged cell and a cell comment is created for it
    Then the cell comment is created properly
    When the merged cell is split
    Then the merged cell is properly split and the cell comment moves to the first cell in the original cell range
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is reopened
    Then the file is saved properly

    Examples:
      | document   |
      | spreadsheet |
