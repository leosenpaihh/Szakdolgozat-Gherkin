# Cluster: 96
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 96

# Source: AOOTest-1899_Comments_hyperlink.html
    Scenario: AOOTest-1899 Comments hyperlink
        Given Open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshots)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for hyperlink in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1898_Comments_table.html
    Scenario: AOOTest-1898 Comments table
        Given Open the sample document FFCMS2007FFCSW_Comment_fortable0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached FFCMS2007FFCSW_Comment_fortable0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for table in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1780_Column_Break.html
    Scenario: AOOTest-1780 Column Break
        Given Open the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Break_ColumnBreak0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the column in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1782_Section_Break.html
    Scenario: AOOTest-1782 Section Break
        Given Open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break) in MS Word 2007 (see attached screenshot:s *.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the section in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1900_Comments_paragraph_alignment.html
    Scenario: AOOTest-1900 Comments paragraph alignment
        Given Open the sample documents FFCMS2007FFCSW_Comment_paragraphalignment0000.docx and FFCMS2007FFCSW_Comment_paragraphalignment0001.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshots: FFCMS2007FFCSW_Comment_paragraphalignment0000.jpg and FFCMS2007FFCSW_Comment_paragraphalignment0001.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the paragraph alignment in comments in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer
