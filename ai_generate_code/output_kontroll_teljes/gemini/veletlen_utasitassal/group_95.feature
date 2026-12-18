# Csoport: 95
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: OpenOffice Test Cases

  Scenario Outline: Check OOXML MS Word support for comments paragraph alignment
    Given I have an apache.org account to access the sample documents
    When I open "<filename>" in MS Word 2007
    And I open the same document in AOO
    Then the display of paragraph alignment in comments should be the same in AOO as it is in MS Word

    Examples:
      | filename |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx |
      | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx |

  Scenario: Copy and paste a sheet in SpreadSheet
    Given I create a SpreadSheet document
    When I input values into the cell range of Sheet1
    And I copy Sheet1 and paste it as a new sheet in the same document with a new name
    And I save the document
    And I reopen the document
    Then the new sheet should appear in the correct position with the correct name
    And the content of the copied sheet should be identical to the original sheet
