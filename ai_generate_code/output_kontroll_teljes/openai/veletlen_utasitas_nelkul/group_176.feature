# Csoport: 176
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: Remove a sheet from SpreadSheet document

  Background:
    Given a new SpreadSheet document

  Scenario: Successfully remove a sheet from the SpreadSheet document
    When I rename the sheet name
    Then the sheet name should be renamed successfully
    And I save the document
    And I reopen the saved document
    Then the sheet name should be the same as changed name in step 2

Feature: Check OOXML support for Footnotes and Endnotes

  Background:
    Given I have an Apache.org account to get the sample document

  Scenario: Validate Footnotes and Endnotes section in AOO
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference
    Then it should display the same between MS Word and AOO Writer
