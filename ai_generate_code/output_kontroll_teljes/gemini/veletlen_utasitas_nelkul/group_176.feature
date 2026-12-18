# Csoport: 176
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: SpreadSheet document management and OOXML feature support

Scenario: Remove a sheet from SpreadSheet document
Given a new SpreadSheet document
When I select a sheet and rename the sheet name
And I save the document
And I reopen the saved document
Then the sheet name should be the same as the changed name

Scenario: Verify Footnotes and Endnotes in OOXML document
Given a sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open the document in AOO
Then the document should open successfully
And the bookmark as cross reference should display the same content as in MS Word 2007
