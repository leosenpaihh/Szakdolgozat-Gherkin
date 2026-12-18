# Csoport: 176
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: Spreadsheet and Document Compatibility Testing

Scenario: Remove a sheet from SpreadSheet document
  Given a new SpreadSheet document is created
  When I select a sheet and rename it
  And I save the document
  And I reopen the saved document
  Then the sheet name should remain as the changed name

Scenario Outline: Verify OOXML Footnotes and Endnotes support
  Given I have a sample document <file> from the repository
  When I open the document in AOO
  Then the document should open successfully
  And the display of cross-referenced bookmarks should be the same as in MS Word 2007

  Examples:
    | file                                 |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx |
