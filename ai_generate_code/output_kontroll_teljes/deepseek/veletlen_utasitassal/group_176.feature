# Csoport: 176
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html

Feature: Spreadsheet and Document Handling

  Scenario: Remove a sheet from a Spreadsheet document
    Given a new Spreadsheet document is created successfully
    When the user selects a Sheet and renames the Sheet name
    Then the Sheet name is renamed successfully
    When the user saves the document
    Then the document is saved successfully
    When the user reopens the saved document
    Then the document opens successfully
    And the sheet name is the same as the changed name

  Scenario: OOXML Footnotes and Endnotes cross reference support
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the user opens the same document in AOO Writer
    Then the document is opened successfully
    And the cross reference bookmark display in AOO Writer is the same as in MS Word 2007
