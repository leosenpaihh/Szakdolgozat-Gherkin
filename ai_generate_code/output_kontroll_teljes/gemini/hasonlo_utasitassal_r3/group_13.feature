# Csoport: 13
# Feltetel: hasonlo_utasitassal_r3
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
    Given I have an apache.org account
    And I have access to the AOO test data repository

  Scenario Outline: Verify OOXML feature support compatibility between MS Word and AOO
    Given I open the sample document "<document>" from the repository in MS Word 2007
    When I open the document in AOO
    Then the document should open successfully
    And the feature "<feature>" should display identically between MS Word and AOO Writer

    Examples:
      | document                                    | feature                     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | FootnotesPosition           |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(NumberedItem) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(heading)    |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(table)      |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(footnote)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(figure)     |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(equation)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(StartAt) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(shape)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(section) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(PageBreak) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(chart)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(bookmark)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(column)  |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(CustomMark) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | EndnotesPosition            |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(graphic) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Cross reference(endnote)    |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(numbering) |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(table)   |
      | MS2007FFCSW_CrossReference_Bookmark0000.docx | Footnotes&Endnotes(NumberFormat) |

  Scenario: Verify Bookmark display consistency
    Given I open the sample document "MS2007FFCSW_Bookmark_Bookmark0000.docx" from the repository in MS Word 2007
    And I enable bookmark indicators in MS Word
    When I open the document in AOO
    Then the document should open successfully
    And the bookmark display should be the same between MS Word and AOO Writer
