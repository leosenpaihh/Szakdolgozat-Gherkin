# Csoport: 13
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
# Teszt: AOOTest-1949_Cross_reference_NumberedItem.html
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-1950_Cross_reference_table.html
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1946_Cross_reference_figure.html
# Teszt: AOOTest-1945_Cross_reference_equation.html
# Teszt: AOOTest-1972_Footnotes_Endnotes_StartAt.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html
# Teszt: AOOTest-1970_Footnotes_Endnotes_section.html
# Teszt: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
# Teszt: AOOTest-1961_Footnotes_Endnotes_chart.html
# Teszt: AOOTest-1943_Cross_referencebookmark.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
# Teszt: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
# Teszt: AOOTest-1966_Footnotes_Endnotes_graphic.html
# Teszt: AOOTest-1944_Cross_reference_endnote.html
# Teszt: AOOTest-1968_Footnotes_Endnotes_numbering.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html
# Teszt: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
# Teszt: AOOTest-1769_Bookmarks-Show_Not_Show.html

Feature: OOXML MS Word support for cross references, footnotes, endnotes, and bookmarks in AOO
  Background:
    Given need apache.org account to get sample document
    And the sample document is opened in MS Word 2007

  Scenario Outline: Check OOXML MS Word support for cross reference and footnote/endnote features in AOO
    Given the sample document <sampleDocument> from svn <svnPath> is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the <feature> is checked as cross reference in step 1 and step 2
    And display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

    Examples:
      | sampleDocument | svnPath | feature |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (FootnotesPosition) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (NumberedItem) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (heading) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (table) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (footnote) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (figure) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (equation) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (StartAt) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (shape) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (section) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (PageBreak) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (chart) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (bookmark) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (column) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (CustomMark) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (EndnotesPosition) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (graphic) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Cross reference (endnote) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (numbering) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (table) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | Footnotes&Endnotes (NumberFormat) |

  Scenario: Check OOXML MS Word support with feature Bookmark (Show or Not Show) in AOO
    Given the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/ is opened in MS Word 2007
    And display the bookmark indicators by following setting:
      """
      If you assign a bookmark to a block of text or to an item, the bookmark will appear in brackets ([…]) on the screen. If you assign a bookmark to a location, the bookmark will appear as an I-beam. The brackets and I-beam are not printed.
      """
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the bookmarks in step 2 and step 3 are checked
    And display in step 3 is the same with display in step 2
    And it displays same between MS Word and AOO Writer
