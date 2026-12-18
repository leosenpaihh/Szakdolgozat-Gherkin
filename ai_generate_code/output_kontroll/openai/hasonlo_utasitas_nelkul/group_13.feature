# Csoport: 13
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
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

Feature: OOXML (MS Word) Support in AOO

  Background: 
    Given I need an apache.org account to get a sample document

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (FootnotesPosition)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (NumberedItem)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (heading)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (table)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (footnote)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (figure)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (equation)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (StartAt)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (shape)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (section)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (PageBreak)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (chart)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (bookmark)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (column)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (CustomMark)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (EndnotesPosition)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (graphic)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Cross reference (endnote)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (numbering)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (table)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Footnotes&Endnotes (NumberFormat)
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    Then the document should open successfully in AOO
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML MS Word support with feature Bookmark (Show or Not Show)
    When I open the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx in MS Word 2007
    Then I display the bookmark indicators by following the setting
    And I open it in AOO
    Then the document should open successfully
    And I check the bookmarks in step 2 and step 3
    Then the display in step 3 should be the same as the display in step 2
