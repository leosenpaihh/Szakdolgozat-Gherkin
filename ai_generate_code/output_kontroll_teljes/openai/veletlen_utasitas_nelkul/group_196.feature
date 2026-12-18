# Csoport: 196
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: Check OOXML (MS Word) support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Cross reference footnote support
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same with the display in step 1

  Scenario: Footnotes and Endnotes position support
    Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    When I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same with the display in step 1
