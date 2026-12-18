# Csoport: 31
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: User Defined Tables and Footnote/Endnote Compatibility

  Scenario: Create User-Defined Tables
    Given a new text document is created
    And the document contains paragraphs, graphics, tables, objects, and shapes
    When I select the menu Create, Reference, Indexes and Tables
    And I set the Index/Table type to User-Defined in the dialog
    And I select options from the Create from section
    And I click OK
    Then a User-Defined table is inserted into the document
    And I can insert multiple User-Defined tables by repeating these steps

  Scenario Outline: Check OOXML support for Footnotes and Endnotes
    Given a sample document "<document_name>" exists in the repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the display of cross-referenced bookmarks should be identical in both MS Word and AOO

    Examples:
      | document_name                             |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |
