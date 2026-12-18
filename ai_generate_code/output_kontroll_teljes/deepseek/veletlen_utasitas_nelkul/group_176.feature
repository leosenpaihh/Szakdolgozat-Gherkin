# Csoport: 176
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: Spreadsheet and Document Handling

Scenario: Remove a sheet from a SpreadSheet document
Given a new SpreadSheet document is created
When a Sheet is selected and renamed
And the document is saved
And the saved document is reopened
Then the sheet name should match the changed name

Scenario: OOXML Footnotes and Endnotes support in AOO
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
When the document is opened in AOO
Then it can be opened successfully
And the bookmark cross reference display in AOO Writer should be the same as in MS Word
