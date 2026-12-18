# Csoport: 196
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: OOXML Cross Reference and Footnote Support in AOO

  Scenario: Verify Cross reference footnote functionality in AOO
    Given I have an apache.org account to access the sample document
    When I open the document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the document should be opened successfully in AOO
    And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word

  Scenario: Verify Footnotes and Endnotes position functionality in AOO
    Given I have an apache.org account to access the sample document
    When I open the document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the document should be opened successfully in AOO
    And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word
