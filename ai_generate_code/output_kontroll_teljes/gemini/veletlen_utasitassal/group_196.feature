# Csoport: 196
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html

Feature: OOXML Cross Reference and Footnote support in AOO

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario Outline: Verify OOXML feature support in AOO
    Given I have opened the sample document <document_name> from <svn_path> in MS Word 2007
    When I open the same document in AOO
    Then the document should open successfully in AOO
    And the display of <feature_name> should be identical between MS Word and AOO Writer

    Examples:
      | document_name | svn_path | feature_name |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes and Endnotes |
