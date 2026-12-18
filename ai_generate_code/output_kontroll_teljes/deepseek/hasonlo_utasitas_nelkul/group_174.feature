# Csoport: 174
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: OOXML MS Word Comments Support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario: AOOTest-1867 Comments bullet support
    Given the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the bullet text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1868 Comments font effect support
    Given the sample documents from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) are opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the font effect of text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1869 Comments font position support
    Given the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) are opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the font position of text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1887 Comments font size support
    Given the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the font size of text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1870 Comments font style support
    Given the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the font style of text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1871 Comments WordArt support
    Given the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comment/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the WordArt text in comment displays the same between MS Word and AOO Writer

  Scenario: AOOTest-1895 Comments numbering support
    Given the sample document FFCMS2007FFCSW_Comment_numbering0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the bullet text in comments displays the same between MS Word and AOO Writer
