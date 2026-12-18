# Csoport: 95
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Comments paragraph alignment in OOXML

Scenario: Check OOXML MS Word support with feature Comments paragraph alignment in AOO
Given I have an apache.org account to access sample documents
When I open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx in MS Word 2007
And I open the documents in AOO
Then the paragraph alignment in comments should display the same between MS Word and AOO Writer

Feature: Copy and paste a sheet

Scenario: Copy and paste a sheet in SpreadSheet
Given I create a SpreadSheet document
When I input some value in Sheet1 cell range
And I copy Sheet1 and paste it as a new sheet to another position in the document
And I set the name for the new sheet
And I save the document
And I reopen the document
Then the copied sheet should be in the correct position with the correct name
And the content in the copied sheet should be the same as the original sheet
