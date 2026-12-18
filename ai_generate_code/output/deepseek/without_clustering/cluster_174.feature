# Cluster: 174
# AI: DEEPSEEK
# Tesztesetek száma: 7

# Source: AOOTest-1867_Comments_bullet.html
Feature: Comments bullet OOXML support
  Scenario: Check OOXML MS Word support with feature Comments bullet in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    When check the bullet text in comment in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1868_Comments_font_effect.html
Feature: Check OOXML MS Word support with feature Comments font effect in AOO

Scenario: AOOTest-1868 Comments font effect
  Given an apache.org account is available to get the sample document
  When opening the following sample documents from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ in MS Word 2007
  And opening it in AOO
  Then it can be opened successfully
  When checking the font effect of text in comment in step 1 and step 2
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1869_Comments_font_position.html
Feature: Comments font position OOXML support
  Scenario: Check OOXML MS Word support with feature Comments font position in AOO
    Given an apache.org account is available to get sample documents
    When the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx are opened from svn in MS Word 2007
    Then the display matches the attached screenshots FFCMS2007FFCSW_Comment_fontposition0000.jpg and FFCMS2007FFCSW_Comment_fontposition0001.jpg
    When the sample documents are opened in AOO
    Then they can be opened successfully
    And the font position of text in comment in MS Word 2007 and AOO Writer displays the same

# Source: AOOTest-1887_Comments_font_size.html
Feature: Check OOXML(MS Word) support with feature Comments (font size), in AOO

  Scenario: Verify comment font size display matches between MS Word 2007 and AOO Writer
    Given an apache.org account to get the sample document
    When open the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And open it in AOO
    Then it can be opened successfully
    And check the font size of text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
    And it displays same between MS Word and AOO Writer

# Source: AOOTest-1870_Comments_font_style.html
Feature: Check OOXML MS Word support with feature Comments font style in AOO

Scenario: Verify comment font style displays the same in AOO Writer as in MS Word 2007
Given apache.org account is available to get the sample document
When Open the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx from svn in MS Word 2007
And Open it in AOO
Then It can be opened successfully
When Check the font style of text in comment in step 1 and step 2 to see display in step 2 is the same with display in step 1
Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1871_Comments_WordArt.html
Feature: Comments WordArt OOXML support

Scenario: Check OOXML MS Word support with Comments WordArt feature in AOO
Given an apache.org account is available to get the sample document
When Open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comment/) in MS Word 2007
And Open it in AOO
Then It can be opened successfully
When Check WordArt text in comment in step 1 and step 2, to see display in step 2 is the same with display in step 1
Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1895_Comments_numbering.html
Feature: Check OOXML(MS Word) support with feature Comments (numbering), in AOO
  Scenario: Verify comments numbering display matches between MS Word and AOO Writer
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSW_Comment_numbering0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And the same document is opened in AOO
    Then it can be opened successfully
    And the bullet text in comments displays the same between MS Word and AOO Writer

