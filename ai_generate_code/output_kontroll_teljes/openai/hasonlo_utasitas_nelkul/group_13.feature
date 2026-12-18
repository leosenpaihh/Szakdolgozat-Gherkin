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

Feature: OOXML Support in AOO for Footnotes and Cross References

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (FootnotesPosition) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(NumberedItem) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(heading) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(table) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(footnote) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(figure) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(equation) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (StartAt) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (shape) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (section) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (PageBreak) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (chart) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(bookmark) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (column) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (CustomMark) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (EndnotesPosition) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (graphic) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Cross reference(endnote) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (numbering) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (table) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Footnotes&Endnotes (NumberFormat) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Scenario: Check OOXML(MS Word) support with feature Bookmark(Show or Not Show) in AOO
    When I open the sample document from svn in MS Word 2007
    Then it can be opened successfully
    And I check the bookmarks in step 2 and step 3
    Then it displays same between MS Word and AOO Writer
