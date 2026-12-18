# Csoport: 13
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: OOXML Support in AOO

Scenario Outline: Check OOXML support for various features in AOO
Given I open the sample document <document> from svn <svn_url> in MS Word 2007
And I <ms_word_action>
When I open it in AOO
Then It can be opened successfully
And I check the bookmark as cross reference in MS Word and AOO
Then It displays same between MS Word and AOO Writer

Examples:
| test_case_id | feature | document | svn_url | ms_word_action |
| AOOTest-1965 | Footnotes&Endnotes (FootnotesPosition) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1949 | Cross reference (NumberedItem) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1948 | Cross reference (heading) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1950 | Cross reference (table) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1947 | Cross reference (footnote) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1946 | Cross reference (figure) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1945 | Cross reference (equation) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1972 | Footnotes&Endnotes (StartAt) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1971 | Footnotes&Endnotes (shape) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1970 | Footnotes&Endnotes (section) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1969 | Footnotes&Endnotes (PageBreak) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1961 | Footnotes&Endnotes (chart) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1943 | Cross reference (bookmark) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1962 | Footnotes&Endnotes (column) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1963 | Footnotes&Endnotes (CustomMark) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1964 | Footnotes&Endnotes (EndnotesPosition) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1966 | Footnotes&Endnotes (graphic) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1944 | Cross reference (endnote) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1968 | Footnotes&Endnotes (numbering) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-2012 | Footnotes&Endnotes (table) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1967 | Footnotes&Endnotes (NumberFormat) | MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | - |
| AOOTest-1769 | Bookmark (Show or Not Show) | MS2007FFCSW_Bookmark_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/ | - |
