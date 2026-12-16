# Cluster: 13
# AI: OPENAI
# Tesztesetek száma: 22

# Source: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
Feature: Check OOXML (MS Word) support with Footnotes & Endnotes Feature

Background:
  Given I have an apache.org account to get sample document

Scenario: Validate FootnotesPosition in AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then it should be opened successfully
  When I open the same document in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1949_Cross_reference_NumberedItem.html
Feature: Check OOXML support with Cross reference (Numbered Item)

  Background:
    Given I have an apache.org account to get a sample document

  Scenario: Verify Cross reference support in AOO
    When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from SVN "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1
    And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1948_Cross_reference_heading.html
Feature: Check OOXML (MS Word) support with feature Cross reference (heading) in AOO

Background: 
  Given the user has an apache.org account to get a sample document

Scenario: Open and verify cross reference in AOO
  When the user opens the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn in MS Word 2007
  Then the document opens successfully in MS Word
  When the user opens the same document in AOO
  Then it can be opened successfully
  When the user checks the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1950_Cross_reference_table.html
Feature: Check OOXML(MS Word) support with feature Cross reference(table) in AOO

Background: 
  Given I have an apache.org account to get a sample document 

Scenario: Validate Cross reference functionality between MS Word and AOO 
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007 
  And I open it in AOO 
  Then it can be opened successfully 
  When I check the bookmark as cross reference in step 1 
  And I check the display in step 2 
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1947_Cross_reference_footnote.html
Feature: Check OOXML support with Cross reference footnote

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify Cross reference footnote support in AOO
    When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn
    And I open it in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1946_Cross_reference_figure.html
Feature: Check OOXML(MS Word) support with feature Cross reference(figure)

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify cross reference support in AOO
  When the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then the document should open successfully
  When the user opens the same document in AOO
  Then it can be opened successfully
  When the user checks the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-1945_Cross_reference_equation.html
Feature: Check OOXML (MS Word) support with feature Cross reference (equation)

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify cross reference equation feature in AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn 
  And I open it in AOO
  Then it should be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1
  And it should display the same between MS Word and AOO Writer

# Source: AOOTest-1972_Footnotes_Endnotes_StartAt.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (StartAt)

Background: 
  Given a valid apache.org account to access the sample document

Scenario: Verify footnotes and endnotes support in AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then it should open successfully
  When I open the same document in AOO
  Then it should open successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1971_Footnotes_Endnotes_shape.html
Feature: Check OOXML support with Footnotes and Endnotes in AOO

Background:
    Given I have an apache.org account to access the sample document

Scenario: Verify Footnotes and Endnotes shape in OOXML support
    When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from the svn repository in MS Word 2007
    Then I should see the document opened successfully
    When I open the same document in AOO
    Then it should be opened successfully
    When I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-1970_Footnotes_Endnotes_section.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify bookmark cross-reference display between MS Word and AOO Writer
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from the svn link "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then I can open it successfully in AOO
  When I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (PageBreak) in AOO

Background:
  Given I have an apache.org account to get a sample document

Scenario: Verify Footnotes and Endnotes handling between MS Word and AOO
  Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  When I open it in AOO
  Then it should be opened successfully
  And I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1961_Footnotes_Endnotes_chart.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (chart) in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Footnotes & Endnotes support in AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  And I open the same document in AOO
  Then the document should be opened successfully in AOO
  And I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 in both MS Word and AOO Writer

# Source: AOOTest-1943_Cross_referencebookmark.html
Feature: Check OOXML(MS Word) support with feature Cross reference(bookmark) in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Cross reference bookmark support
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
  And I upload the sample document from the repository
  Then it should open successfully in AOO
  And I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-1962_Footnotes_Endnotes_column.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (column) in AOO

Background:
  Given the user has an apache.org account to access the sample document

Scenario: Verify Footnotes & Endnotes support in AOO
  When the user opens the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then the document should be opened successfully in MS Word 2007
  When the user opens the same document in AOO
  Then the document should be opened successfully in AOO
  When the user checks the bookmark as cross-reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 for both MS Word and AOO Writer

# Source: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (CustomMark)

Background:
  Given the user has an apache.org account to access the sample document

Scenario: Verify footnotes and endnotes functionality
  When the user opens the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from the svn link "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  And the user opens the same document in AOO
  Then the document is opened successfully in AOO
  And the user checks the bookmark as cross reference in step 1 and step 2
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
Feature: Check OOXML (MS Word) support with Footnotes & Endnotes feature

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify EndnotesPosition support in AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  Then the document should open successfully
  When I open the same document in AOO
  Then it should also open successfully
  When I check the bookmark as a cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-1966_Footnotes_Endnotes_graphic.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (graphic)

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify footnotes and endnotes graphic support
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
  Then I should see the document open successfully
  When I open the same document in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1944_Cross_reference_endnote.html
Feature: Check OOXML(MS Word) support with feature Cross reference(endnote) in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Validate cross reference functionality between MS Word and AOO
  Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  When I open it in AOO
  Then it should be opened successfully
  And I check the bookmark as cross reference in both MS Word and AOO
  Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1968_Footnotes_Endnotes_numbering.html
Feature: Check OOXML (MS Word) support with Footnotes & Endnotes (numbering) in Apache OpenOffice

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Footnotes & Endnotes numbering in MS Word and AOO
  When I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  And I open the same document in AOO
  Then the document should be opened successfully in AOO
  And I check the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1 between MS Word and AOO Writer

# Source: AOOTest-2012_Footnotes_Endnotes_table.html
Feature: Check OOXML (MS Word) support with feature Footnotes & Endnotes (table) in AOO

Background:
  Given I have an apache.org account to get the sample document

Scenario: Compare the display of bookmarks as cross references between MS Word and AOO Writer
  Given I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007
  When I open the document in AOO
  Then it can be opened successfully
  And I check the bookmark as cross reference in step 1
  And I check the bookmark as cross reference in step 2
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
Feature: Check OOXML(MS Word) support with feature Footnotes&Endnotes (NumberFormat) in AOO

Background: 
    Given the user has an apache.org account 
    And the sample document is available at the provided SVN link

Scenario: Validate compatibility of bookmark cross-references between MS Word and AOO 
    When the user opens the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" in MS Word 2007 
    Then the document should open successfully 
    When the user opens the same document in AOO 
    Then it should also open successfully 
    When the user checks the bookmark as cross reference in MS Word 
    And the user checks the bookmark as cross reference in AOO 
    Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1769_Bookmarks-Show_Not_Show.html
Feature: Check OOXML (MS Word) support with feature Bookmark (Show or Not Show) in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Display bookmarks in both MS Word and AOO Writer
  When I open the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/) in MS Word 2007
  And I display the bookmark indicators by following the setting
  Then I should see the bookmark indicators in brackets on the screen
  When I open the same document in AOO
  Then it should open successfully
  And I check the bookmarks in both applications
  Then the display in AOO should be the same as the display in MS Word

