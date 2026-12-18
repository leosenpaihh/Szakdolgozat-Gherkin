# Csoport: 196
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: Verify OOXML (MS Word) Support in Apache OpenOffice

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML feature support
    When the user opens the sample document "<document>" in MS Word 2007
    Then the document should open successfully in AOO
    And the display in step 2 should be the same as in step 1

    Examples:
      | document                                       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx |
