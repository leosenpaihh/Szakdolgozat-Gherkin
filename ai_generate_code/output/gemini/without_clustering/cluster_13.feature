# Cluster: 13
# AI: GEMINI
# Tesztesetek száma: 22

# Source: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
Feature: Footnotes and Endnotes position support in AOO

  Scenario: Verify Footnotes and Endnotes position compatibility with MS Word
    Given I have an Apache OpenOffice account
    And I have downloaded the document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO Writer
    And the bookmark cross-reference display should be the same in AOO Writer as it is in MS Word 2007

# Source: AOOTest-1949_Cross_reference_NumberedItem.html
Feature: Cross reference NumberedItem support in AOO

  Scenario: Verify OOXML cross reference NumberedItem display in AOO
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the cross reference display in AOO Writer should be the same as in MS Word 2007

# Source: AOOTest-1948_Cross_reference_heading.html
Feature: Cross reference heading support in AOO

  Background:
    Given I have an apache.org account to access the test data

  Scenario: Check OOXML support for cross reference heading
    Given I download the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the cross reference display in AOO should be the same as the display in MS Word 2007

# Source: AOOTest-1950_Cross_reference_table.html
Feature: AOOTest-1950 Cross reference table support in AOO

Background:
Given I have an apache.org account to access the test data repository

Scenario: Check OOXML MS Word cross reference table support in AOO
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
When I open the document in AOO
Then the document should open successfully
And the bookmark cross reference display in AOO should be the same as in MS Word 2007

# Source: AOOTest-1947_Cross_reference_footnote.html
Feature: Cross reference footnote support in AOO

  Scenario: Verify cross reference footnote consistency between MS Word and AOO
    Given I have an apache.org account to access sample documents
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the bookmark cross reference display in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1946_Cross_reference_figure.html
Feature: Cross reference figure support in Apache OpenOffice

  Background:
    Given I have an Apache OpenOffice account
    And I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository

  Scenario: Check OOXML MS Word cross reference figure support
    Given the document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When I open the document in Apache OpenOffice
    Then the document should be opened successfully
    And the bookmark cross reference display in Apache OpenOffice should match the display in MS Word 2007

# Source: AOOTest-1945_Cross_reference_equation.html
Feature: Cross reference equation support in AOO

  Scenario: Verify cross reference equation consistency between MS Word and AOO
    Given I have an apache.org account to access the sample document
    When I open the document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the document MS2007FFCSW_CrossReference_Bookmark0000.docx in AOO
    Then the document should open successfully in AOO
    And the cross reference bookmark display in AOO should match the display in MS Word 2007

# Source: AOOTest-1972_Footnotes_Endnotes_StartAt.html
Feature: Footnotes and Endnotes StartAt support in AOO

  Scenario: Verify Footnotes and Endnotes StartAt functionality in OOXML documents
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache OpenOffice test repository
    When I open the document in MS Word 2007
    And I open the same document in Apache OpenOffice
    Then the document should open successfully in Apache OpenOffice
    And the bookmark as cross reference should display the same content in Apache OpenOffice as it does in MS Word 2007

# Source: AOOTest-1971_Footnotes_Endnotes_shape.html
Feature: Check OOXML support with feature Footnotes and Endnotes shape in AOO

  Scenario: Verify Footnotes and Endnotes cross-reference consistency between MS Word 2007 and AOO
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the document should be opened successfully in AOO
    And the bookmark cross-reference should display the same content in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1970_Footnotes_Endnotes_section.html
Feature: Support for Footnotes and Endnotes in OOXML documents

  Background:
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the Apache SVN repository

  Scenario: Check OOXML(MS Word) support with feature Footnotes and Endnotes in AOO
    Given I have opened the sample document in MS Word 2007
    When I open the same document in AOO Writer
    Then the document should open successfully
    And the bookmark cross reference display in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
Feature: OOXML MS Word support for Footnotes and Endnotes with Page Breaks

  Scenario: Check Footnotes and Endnotes support in AOO with sample document
    Given I have an apache.org account to access the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    And I open the same document in AOO
    Then AOO should open the document successfully
    And the bookmark cross reference display in AOO should be the same as in MS Word 2007

# Source: AOOTest-1961_Footnotes_Endnotes_chart.html
Feature: AOOTest-1961 Footnotes and Endnotes support in AOO

  Scenario: Check OOXML support for Footnotes and Endnotes in AOO
    Given I have an apache.org account to access the test data repository
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the subversion repository in MS Word 2007
    And I open the same document in AOO
    Then the document should be opened successfully in AOO
    And the bookmark as cross reference should display the same content in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1943_Cross_referencebookmark.html
Feature: OOXML MS Word cross reference bookmark support

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario: Verify Cross-reference bookmark support in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When I open the document in AOO
    Then the document should be opened successfully
    And the display of the bookmark as a cross-reference in AOO should match the display in MS Word 2007

# Source: AOOTest-1962_Footnotes_Endnotes_column.html
Feature: OOXML MS Word Footnotes and Endnotes support

  Scenario: Check Footnotes and Endnotes column support in AOO
    Given I have an apache.org account to access the test data
    And I have the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the document should be opened successfully in AOO Writer
    And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
Feature: OOXML MS Word Footnotes and Endnotes CustomMark support in AOO

Background:
Given I have an apache.org account to access the test data repository

Scenario: Verify Footnotes and Endnotes CustomMark consistency between MS Word 2007 and AOO
Given I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository
When I open the document in AOO
Then the document should open successfully
And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
Feature: AOOTest-1964 Footnotes and Endnotes Position support in AOO

Background:
Given I have an apache.org account to access the test data repository

Scenario: Verify EndnotesPosition support in OOXML documents
Given I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository in MS Word 2007
When I open the same document in AOO
Then the document should open successfully
And the bookmark used as a cross-reference should display identically in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1966_Footnotes_Endnotes_graphic.html
Feature: Footnotes and Endnotes support for OOXML documents

Scenario: Check OOXML MS Word support with Footnotes and Endnotes feature
  Given I have an apache.org account to access the sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
  And I open the same document in AOO
  Then the document should open successfully in AOO
  And the bookmark cross reference display in AOO should be the same as the display in MS Word 2007

# Source: AOOTest-1944_Cross_reference_endnote.html
Feature: Cross reference endnote support in AOO

  Background:
    Given I have access to the apache.org SVN repository
    And I have downloaded the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx

  Scenario: Check OOXML(MS Word) support with feature Cross reference(endnote) in AOO
    Given the document is opened in MS Word 2007
    When I open the document in AOO
    Then it should open successfully
    And the cross reference endnote display in AOO should be the same as in MS Word 2007

# Source: AOOTest-1968_Footnotes_Endnotes_numbering.html
Feature: OOXML MS Word Footnotes and Endnotes numbering support

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario: Verify Footnotes and Endnotes numbering consistency between MS Word and AOO
    Given I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the svn repository in MS Word 2007
    When I open the same document in AOO
    Then the document should open successfully in AOO
    And the bookmark as cross reference should display the same numbering in AOO as it does in MS Word 2007

# Source: AOOTest-2012_Footnotes_Endnotes_table.html
Feature: Support for Footnotes and Endnotes in tables within AOO

Background:
Given I have an apache.org account to access the test data repository
And I have downloaded the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository

Scenario: Verify Footnotes and Endnotes in tables are preserved when opening an MS Word document in AOO
Given I open the document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
When I open the same document in AOO
Then the document should open successfully in AOO
And the bookmark displayed as a cross reference should appear identical in AOO as it does in MS Word 2007

# Source: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
Feature: Check OOXML(MS Word) support with feature Footnotes&Endnotes (NumberFormat) in AOO

  Scenario: Verify Footnotes and Endnotes number formatting consistency between MS Word and AOO
    Given I have access to the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from the SVN repository
    When I open the sample document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the bookmark as cross reference should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1769_Bookmarks-Show_Not_Show.html
Feature: OOXML MS Word Bookmark Show or Not Show support in AOO

  Scenario: Verify AOO Writer displays bookmarks consistently with MS Word 2007
    Given I have an apache.org account to access the test data
    And I open the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from the SVN repository in MS Word 2007
    And I enable the display of bookmark indicators in MS Word 2007
    When I open the same document in AOO Writer
    Then the document should open successfully
    And the bookmark indicators in AOO Writer should display the same as they appear in MS Word 2007

