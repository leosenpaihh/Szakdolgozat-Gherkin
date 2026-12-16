# Cluster: 13
# AI: GEMINI
# Tesztesetek száma: 22

Feature: OOXML MS Word Support in AOO

  Background:
    Given I have an apache.org account to access the test data

  Scenario Outline: Validate OOXML feature support in AOO Writer
    Given I have the sample document "<document>" from "<url>"
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the display of "<feature>" should be the same between MS Word and AOO Writer

    Examples:
      | document                                 | url                                                                                                     | feature                          |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | FootnotesPosition                |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(NumberedItem)    |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(heading)         |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(table)           |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(footnote)        |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(figure)          |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(equation)        |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (StartAt)     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (shape)       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (section)     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (PageBreak)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (chart)       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(bookmark)        |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (column)      |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (CustomMark)  |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | EndnotesPosition                 |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (graphic)     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference(endnote)         |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (numbering)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (table)       |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (NumberFormat)|

  Scenario: Validate Bookmark show/hide support in AOO Writer
    Given I have the sample document "MS2007FFCSW_Bookmark_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/"
    When I open the document in MS Word 2007
    And I configure the bookmark display settings
    And I open the document in AOO Writer
    Then the bookmarks should display the same between MS Word and AOO Writer