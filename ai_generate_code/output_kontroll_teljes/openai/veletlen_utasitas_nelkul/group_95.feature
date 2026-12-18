# Csoport: 95
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Check OOXML support with Comments paragraph alignment in AOO

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify paragraph alignment in comments
    When I open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx in MS Word 2007
    Then it should open successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the paragraph alignment in comments in step 1 and step 2
    Then it should display the same between MS Word and AOO Writer

Feature: Copy and paste a sheet in SpreadSheet

  Scenario: Verify copy and paste functionality in SpreadSheet
    Given I create a SpreadSheet document
    Then SpreadSheet should be created successfully
    When I input some value in Sheet1 cell range
    Then it should be input successfully
    When I copy Sheet1 and paste Sheet1 as a new sheet to another position in this SpreadSheet document and set the name for the new sheet
    Then it should copy and paste Sheet1 successfully
    When I save the document
    Then the document should be saved successfully
    When I reopen the document and check the copied and pasted document
    Then the copied and pasted document should be in the correct position in the SpreadSheet document, have the correct Sheet name, and the content in the copied and pasted sheet should be the same
