# Csoport: 33
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-1780_Column_Break.html

Feature: Table Content Vertical Alignment and Column Break support

  Background:
    Given I have opened AOO

  Scenario Outline: Set table content vertical alignment
    Given I create a new text document
    And I insert a table and set table content vertical alignment as <alignment>
    When I save to <format>, close and reopen the document
    Then the table content vertical alignment should be preserved as <alignment>
    And I close AOO

    Examples:
      | alignment | format |
      | bottom    | odt    |
      | center    | odt    |
      | top       | odt    |
      | bottom    | doc    |
      | center    | doc    |
      | top       | doc    |

  Scenario: Check OOXML column break support
    Given I have a sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx from svn
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the column display in AOO Writer should be the same as in MS Word 2007
