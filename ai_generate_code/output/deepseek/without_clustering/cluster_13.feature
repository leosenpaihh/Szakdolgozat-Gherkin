# Cluster: 13
# AI: DEEPSEEK
# Tesztesetek száma: 22

# Source: AOOTest-1965_Footnotes_Endnotes_FootnotesPosition.html
Feature: Footnotes and Endnotes Position Support in OOXML Documents

Scenario: Verify footnote and endnote position support with cross-reference bookmarks
Given an apache.org account is required to get the sample document
When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
And I open the same document in AOO
Then the document can be opened successfully in AOO
And I check the bookmark as cross reference in MS Word and in AOO Writer
Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1949_Cross_reference_NumberedItem.html
Feature: Cross reference NumberedItem OOXML support
  Check OOXML (MS Word) support with the Cross reference (NumberedItem) feature in AOO

  Scenario: Verify NumberedItem cross reference display matches between MS Word and AOO Writer
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    And the same document is opened in AOO
    Then the document can be opened successfully in AOO
    When the bookmark as cross reference is checked in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1
    And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1948_Cross_reference_heading.html
Feature: Cross reference heading OOXML support

Scenario: Check OOXML MS Word support with feature Cross reference heading in AOO
  Given apache.org account is available to get sample document
  When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the bookmark as cross reference in step 1 and step 2
  Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1950_Cross_reference_table.html
Feature: Cross reference table support with OOXML (MS Word)

  Scenario: Check OOXML (MS Word) support with feature Cross reference(table) in AOO
    Given an apache.org account to get the sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1947_Cross_reference_footnote.html
Feature: Cross reference footnote support with OOXML (MS Word) documents

Scenario: Check OOXML MS Word support for cross reference footnote in AOO
Given an apache.org account is available to get the sample document
When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
And I open the same document in AOO
Then the document can be opened successfully in AOO
And I check the bookmark as cross reference in step 1 and step 2
And the display in step 2 is the same as the display in step 1
And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1946_Cross_reference_figure.html
Feature: Cross reference figure OOXML support

Scenario: Check OOXML MS Word support with Cross reference figure in AOO
Given an apache.org account to get the sample document
When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened from svn in MS Word 2007
And the same document is opened in AOO
Then it can be opened successfully
And the bookmark as cross reference in both applications displays the same between MS Word and AOO Writer

# Source: AOOTest-1945_Cross_reference_equation.html
Feature: Cross reference equation OOXML support

Scenario: Check OOXML support with feature Cross reference for equation
  Given Need apache.org account to get sample document
  When Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the bookmark as cross reference in step 1 and step 2 to see display in step 2 is the same with display in step 1
  Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1972_Footnotes_Endnotes_StartAt.html
Feature: Check OOXML (MS Word) support with Footnotes and Endnotes (StartAt) in AOO

Scenario: Verify cross reference bookmark display matches between MS Word and AOO Writer
  Given an apache.org account is available to get the sample document
  When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
  And the sample document is opened in AOO
  Then the document can be opened successfully in AOO
  And the bookmark as cross reference in step 1 and step 2 is checked
  And the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1971_Footnotes_Endnotes_shape.html
Feature: Footnotes and Endnotes shape support in OOXML documents

  Scenario: Verify OOXML MS Word document with Footnotes and Endnotes shape opens correctly in AOO
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    And the same document is opened in AOO
    Then the document can be opened successfully in AOO
    And the bookmark as cross reference in MS Word 2007 displays the same as in AOO Writer

# Source: AOOTest-1970_Footnotes_Endnotes_section.html
Feature: OOXML footnotes and endnotes section support

  Scenario: Open and verify footnotes and endnotes in OOXML document
    Given a user has an apache.org account to get the sample document
    When the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
    And the user opens it in AOO
    Then it can be opened successfully
    When the user checks the bookmark as cross reference in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1969_Footnotes_Endnotes_PageBreak.html
Feature: OOXML Footnotes and Endnotes PageBreak support in AOO

Scenario: Verify cross reference bookmark display between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
And the same sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in AOO
Then the document can be opened successfully in AOO
And the bookmark as cross reference checked in MS Word 2007 and in AOO Writer displays the same between MS Word and AOO Writer

# Source: AOOTest-1961_Footnotes_Endnotes_chart.html
Feature: OOXML support with Footnotes and Endnotes chart

Scenario: Verify cross reference bookmark display between MS Word 2007 and AOO Writer
  Given an apache.org account is available to get the sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And I open the same document in AOO
  Then the document can be opened successfully in AOO
  When I check the bookmark as cross reference in MS Word 2007 and in AOO Writer
  Then the display in AOO Writer is the same as the display in MS Word 2007

# Source: AOOTest-1943_Cross_referencebookmark.html
Feature: Cross reference bookmark support in OOXML MS Word documents

Scenario: Verify cross reference bookmark display between MS Word 2007 and AOO Writer
  Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/
  When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
  And the same document is opened in AOO
  Then it can be opened successfully in AOO
  When the bookmark as cross reference is checked in the MS Word 2007 display and the AOO display
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1962_Footnotes_Endnotes_column.html
Feature: OOXML Footnotes and Endnotes Column Support

Scenario: Verify OOXML footnotes and endnotes column support in AOO
  Given an apache.org account is available to get the sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1963_Footnotes_Endnotes_CustomMark.html
Feature: Check OOXML (MS Word) support with feature Footnotes and Endnotes (CustomMark) in AOO

Scenario: Verify Footnotes and Endnotes with CustomMark in OOXML document
  Given an apache.org account is available to get the sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/) in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1964_Footnotes_Endnotes_EndnotesPosition.html
Feature: Endnotes Position Support in OOXML Documents

Scenario: Verify endnotes position when opening MS Word 2007 document in AOO
  Given an apache.org account is available to access sample documents
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And I open the same document in AOO
  Then the document opens successfully in AOO
  And the bookmark as cross reference display in AOO Writer is the same as in MS Word 2007

# Source: AOOTest-1966_Footnotes_Endnotes_graphic.html
Feature: Footnotes and Endnotes graphic OOXML support

Scenario: Verify Footnotes and Endnotes graphic support with OOXML document
  Given an apache.org account is available to get the sample document
  When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the bookmark as cross reference in step 1 and step 2
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1944_Cross_reference_endnote.html
Feature: Cross reference endnote OOXML support

Scenario: Verify cross reference endnote display in AOO Writer matches MS Word
  Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn
  When I open the sample document in MS Word 2007
  And I open the same document in AOO
  Then the document can be opened successfully in AOO
  And I check the bookmark as cross reference in MS Word 2007
  And I check the bookmark as cross reference in AOO Writer
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1968_Footnotes_Endnotes_numbering.html
Feature: Footnotes and Endnotes numbering with OOXML support

Scenario: Verify OOXML MS Word support for Footnotes and Endnotes numbering
Given an apache.org account is available to get the sample document
When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
And I open the same document in AOO
Then the document opens successfully in AOO
And the bookmark as cross reference display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-2012_Footnotes_Endnotes_table.html
Feature: Footnotes and Endnotes table support in OOXML documents

  Scenario: Verify OOXML support for footnotes and endnotes in tables
    Given apache.org account is available to get sample document
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    And I open the same document in AOO
    Then it can be opened successfully in AOO
    And I check the bookmark as cross reference in MS Word 2007
    And I check the bookmark as cross reference in AOO Writer
    Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1967_Footnotes_Endnotes_NumberFormat.html
Feature: Footnotes and Endnotes Number Format OOXML Support

Scenario: Verify OOXML footnotes and endnotes number format support
  Given a user has an apache.org account to access sample documents
  When the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/ in MS Word 2007
  And the user opens the same document in AOO
  Then the document can be opened successfully in AOO
  And the bookmark as cross reference display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-1769_Bookmarks-Show_Not_Show.html
Feature: OOXML MS Word Bookmark Support

Scenario: Check bookmark show/not show display in AOO Writer matches MS Word
Given an apache.org account is available to get the sample document
And the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx is opened in MS Word 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/bookmark/
When bookmark indicators are displayed by following the setting that assigns a bookmark to a block of text or item so the bookmark appears in brackets ([...]) on the screen, and a bookmark assigned to a location appears as an I-beam, with the brackets and I-beam not printed
And the sample document is opened in AOO
Then the document can be opened successfully
And the bookmarks checked in MS Word and AOO Writer display the same between MS Word and AOO Writer

