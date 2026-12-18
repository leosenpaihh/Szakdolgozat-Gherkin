# Csoport: 13
# Feltetel: hasonlo_utasitassal_r3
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

Feature: OOXML (MS Word) support for cross references, footnotes, endnotes, and bookmarks in AOO

  Scenario Outline: Check OOXML support for <feature> in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the cross reference display in step 2 is the same as in step 1 between MS Word and AOO Writer

    Examples:
      | feature |
      | Footnotes&Endnotes (FootnotesPosition) |
      | Cross reference (NumberedItem) |
      | Cross reference (heading) |
      | Cross reference (table) |
      | Cross reference (footnote) |
      | Cross reference (figure) |
      | Cross reference (equation) |
      | Footnotes&Endnotes (StartAt) |
      | Footnotes&Endnotes (shape) |
      | Footnotes&Endnotes (section) |
      | Footnotes&Endnotes (PageBreak) |
      | Footnotes&Endnotes (chart) |
      | Cross reference (bookmark) |
      | Footnotes&Endnotes (column) |
      | Footnotes&Endnotes (CustomMark) |
      | Footnotes&Endnotes (EndnotesPosition) |
      | Footnotes&Endnotes (graphic) |
      | Cross reference (endnote) |
      | Footnotes&Endnotes (numbering) |
      | Footnotes&Endnotes (table) |
      | Footnotes&Endnotes (NumberFormat) |

  Scenario: Check OOXML support for Bookmark (Show or Not Show) in AOO
    Given the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/) is opened in MS Word 2007
    And the bookmark indicators are displayed by following setting: if a bookmark is assigned to a block of text or to an item, the bookmark appears in brackets on the screen; if a bookmark is assigned to a location, the bookmark appears as an I-beam; the brackets and I-beam are not printed
    When the document is opened in AOO
    Then it can be opened successfully
    And the bookmark display in step 3 is the same as in step 2 between MS Word and AOO Writer
