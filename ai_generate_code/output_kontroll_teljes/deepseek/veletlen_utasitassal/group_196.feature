# Csoport: 196
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: OOXML Cross-reference and Endnotes support in AOO

  Scenario: AOOTest-1947 Cross-reference footnote support
    Given an apache.org account is available to obtain the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And the same document is opened in AOO
    Then it can be opened successfully in AOO
    And the bookmark as cross reference display in AOO Writer is the same as in MS Word

  Scenario: AOOTest-1964 Footnotes and Endnotes EndnotesPosition support
    Given an apache.org account is available to obtain the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And the same document is opened in AOO
    Then it can be opened successfully in AOO
    And the bookmark as cross reference display in AOO Writer is the same as in MS Word
