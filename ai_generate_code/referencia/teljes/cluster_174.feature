# Cluster: 174
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 7

Feature: Cluster 174

# Source: AOOTest-1867_Comments_bullet.html
    Scenario: AOOTest-1867 Comments bullet
        Given Open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_bullets0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the bullet text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1868_Comments_font_effect.html
    Scenario: AOOTest-1868 Comments font effect
        Given Open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshots: )
        When Open it in AOO
        Then It can be opened successfully
        When Check the font effect of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1869_Comments_font_position.html
    Scenario: AOOTest-1869 Comments font position
        Given Open the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) in MS Word 2007 (see attached screenshots: FFCMS2007FFCSW_Comment_fontposition0000.jpg and FFCMS2007FFCSW_Comment_fontposition0001.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the font position of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1887_Comments_font_size.html
    Scenario: AOOTest-1887 Comments font size
        Given Open the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_fontsize0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the font size of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1870_Comments_font_style.html
    Scenario: AOOTest-1870 Comments font style
        Given Open the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_fontstyle0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the font style of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1871_Comments_WordArt.html
    Scenario: AOOTest-1871 Comments WordArt
        Given Open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comment/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_forartword0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check WordArt text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1895_Comments_numbering.html
    Scenario: AOOTest-1895 Comments numbering
        Given Open the sample document FFCMS2007FFCSW_Comment_numbering0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_numbering0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the bullet text in comments in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer
