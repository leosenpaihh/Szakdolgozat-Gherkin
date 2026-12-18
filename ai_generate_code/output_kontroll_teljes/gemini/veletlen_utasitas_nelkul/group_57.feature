# Csoport: 57
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: TOC Cross Page Functionality

Scenario: Verify TOC cross page can be loaded, exported to DOC and exported to ODT
  Given I have downloaded the sample file locally
  When I start AOO and open the sample file
  Then the sample file should be opened successfully
  And the TOC in the first page should match the TOC in MS Word 2003
  When I save the file as DOC format
  Then the file should be saved successfully
  When I close the saved DOC file and reopen it in AOO
  Then the TOC should match the original results
  When I reopen the saved DOC file in MS Word 2003
  Then the TOC should display correctly and match the original doc file
  When I open the original sample file in AOO writer
  And I save it as ODT format
  And I close and reopen the new saved ODT file in AOO
  Then the TOC in AOO should be the same as that in MS Word 2003

Feature: OOXML Font Style Support

Scenario: Check OOXML(MS Word) support with feature Font style in AOO
  Given I have obtained the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx
  When I open the sample document in MS Word 2007
  And I open it in AOO
  Then it should be opened successfully
  And the character styles should display the same between MS Word and AOO Writer

Feature: Data Validity Criteria for Whole Numbers

Scenario: Verify validity criteria for whole numbers less than or equal to value
  Given I create a new spreadsheet
  When I select a cell range and navigate to Data - Validity
  And I select the Criteria tab
  And I select Whole Numbers from Allow
  And I select the Error Alert tab
  And I check Show error message when invalid values are entered
  And I input error messages and click OK
  Then the Validity dialog should be closed
  When I input 99 in the range and press Enter
  Then no message dialog should appear
  When I input 100 in the range and press Enter
  Then no message dialog should appear
  When I input 101 in the range and press Enter
  Then a stop message dialog should appear
  And the input 101 should not be accepted
  When I input 45.5 in the range and press Enter
  Then a stop message dialog should appear
  And the input 45.5 should not be accepted
  When I input letters in the range and press Enter
  Then a stop message dialog should appear
  And the input letters should not be accepted
