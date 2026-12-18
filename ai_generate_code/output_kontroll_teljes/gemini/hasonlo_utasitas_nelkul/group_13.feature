# Csoport: 13
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: AOO OOXML MS Word Compatibility Support

  Background:
    Given I have an apache.org account to access the sample documents

  Scenario Outline: Verify <feature_name> support in AOO
    Given I open the sample document "<document>" in MS Word 2007
    When I open the document in AOO
    Then it opens successfully
    And the display in AOO matches the display in MS Word 2007

    Examples:
      | feature_name | document |
      | FootnotesPosition | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | NumberedItem | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceHeading | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceTable | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceFootnote | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceFigure | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceEquation | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesStartAt | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesShape | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesSection | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesPageBreak | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesChart | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceBookmark | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesColumn | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesCustomMark | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesEndnotesPosition | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesGraphic | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | CrossReferenceEndnote | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesNumbering | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesTable | MS2007FFCSW_CrossReference_Bookmark0000.docx |
      | FootnotesEndnotesNumberFormat | MS2007FFCSW_CrossReference_Bookmark0000.docx |

  Scenario: Verify Bookmark Show or Not Show support in AOO
    Given I open the sample document "MS2007FFCSW_Bookmark_Bookmark0000.docx" in MS Word 2007
    And I display the bookmark indicators in MS Word
    When I open the document in AOO
    Then it opens successfully
    And the bookmark display in AOO matches the display in MS Word 2007
