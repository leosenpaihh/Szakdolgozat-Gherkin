# Csoport: 13
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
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

Feature: OOXML Support in Apache OpenOffice

Background:
Given I have an Apache OpenOffice account
And I have access to the test data repository

Scenario Outline: Verify MS Word 2007 features in AOO Writer
Given I open the sample document <document> from <url> in MS Word 2007
When I open the same document in AOO Writer
Then the document should open successfully
And the feature <feature_name> should display the same as in MS Word 2007

Examples:
| document | url | feature_name |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | FootnotesPosition |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | NumberedItem |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | heading |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | table |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | footnote |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | figure |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | equation |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | StartAt |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | shape |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | section |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | PageBreak |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | chart |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | bookmark |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | column |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | CustomMark |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | EndnotesPosition |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | graphic |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | endnote |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | numbering |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | table_footnote |
| MS2007FFCSW_CrossReference_Bookmark0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ | NumberFormat |

Scenario: Verify bookmark visibility in AOO
Given I open the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/ in MS Word 2007
And I configure the bookmark display settings
When I open the document in AOO Writer
Then the document opens successfully
And the bookmark display in AOO Writer should match the MS Word 2007 display
