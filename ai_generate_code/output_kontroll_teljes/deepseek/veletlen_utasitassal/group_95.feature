# Csoport: 95
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: OOXML Comments and Spreadsheet Operations

  Scenario Outline: Check OOXML support with Comments paragraph alignment
    Given a sample document "<document>" obtained from "<source>"
    When the document is opened in MS Word 2007
    And the document is opened in AOO
    Then the paragraph alignment in comments displays the same in both applications

    Examples:
      | document | source |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |
      | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ |

  Scenario: Copy and paste a sheet in Spreadsheet
    Given a Spreadsheet document is created
    When values are input in Sheet1 cell range
    And Sheet1 is copied and pasted as a new sheet to another position in the document
    And the new sheet is renamed
    And the document is saved
    And the document is reopened
    Then the copied sheet is in the correct position with the correct name
    And the content in the copied sheet is the same as the original
