# Csoport: 95
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Validate Apache OpenOffice functionalities

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with feature Comments
    When I open the sample documents <doc1> and <doc2> in MS Word 2007
    Then it should open successfully in MS Word
    When I open the same documents in AOO
    Then it should open successfully in AOO
    When I check the paragraph alignment in comments
    Then the display should be the same between MS Word and AOO Writer

    Examples:
      | doc1                                      | doc2                                      |
      | FFCMS2007FFCSW_Comment_paragraphalignment0000.docx | FFCMS2007FFCSW_Comment_paragraphalignment0001.docx |

  Scenario: Copy and paste a sheet in Spreadsheet
    Given I create a Spreadsheet document
    Then the Spreadsheet should be created successfully
    When I input some values in Sheet1 cell range
    Then the input should be successful
    When I copy Sheet1 and paste it as a new sheet in another position and set the name for the new sheet
    Then it should copy and paste Sheet1 successfully
    When I save the document
    Then the document should be saved successfully
    When I reopen the document and check the copy and paste sheet
    Then the copy and paste sheet should be in the correct position, have the correct sheet name, and the content should be the same
