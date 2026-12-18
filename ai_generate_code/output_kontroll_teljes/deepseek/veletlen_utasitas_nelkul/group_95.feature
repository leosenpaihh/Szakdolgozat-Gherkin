# Csoport: 95
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html
# Teszt: AOOTest-12_Copy_and_paster_a_sheet.html

Feature: Comments paragraph alignment support

  Scenario: Check OOXML support with feature Comments paragraph alignment in AOO
    Given apache.org account is needed to get sample document
    When Open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx from svn in MS Word 2007
    And Open it in AOO
    Then It can be opened successfully
    And Check the paragraph alignment in comments in step 1 and step 2 to see display in step 2 is the same with display in step 1
    And It displays same between MS Word and AOO Writer

Feature: Copy and paste a sheet in SpreadSheet

  Scenario: Copy and paste a sheet in SpreadSheet
    Given Create a SpreadSheet document
    Then SpreadSheet create successfully
    When Input some value in Sheet1 cell range
    Then Input successfully
    And Copy Sheet1 and paste Sheet1 as new sheet to other position in this SpreadSheet document and set the name for the new Sheet
    Then Copy and Paste Sheet1 successfully
    And Save the document
    Then Save document successfully
    When Reopen the document and check the copy and paste document
    Then The copy and paste document in correct position in the SpreadSheet document and have correct Sheet name
    And At last the content in Copy and Paste sheet should be same
