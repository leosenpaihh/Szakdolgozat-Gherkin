# Cluster: 174
# AI: GEMINI
# Tesztesetek száma: 7

# Source: AOOTest-1867_Comments_bullet.html
Feature: AOOTest-1867 Comments bullet support in AOO

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario: Check OOXML MS Word support for bullet points in comments
    Given I have the sample document FFCMS2007FFCSW_Comment_bullets0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the document should be opened successfully
    And the bullet text in the comment should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1868_Comments_font_effect.html
Feature: Check OOXML(MS Word) support with feature Comments (font effect) in AOO

  Scenario: Verify font effects in comments between MS Word and AOO
    Given I have an apache.org account to access the sample documents
    When I open the sample documents from the repository in MS Word 2007
    And I open the same documents in AOO
    Then the documents open successfully in AOO
    And the font effect of the text in the comments displays the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1869_Comments_font_position.html
Feature: Check OOXML(MS Word) support with feature Comments (font position), in AOO

  Scenario: Verify font position in comments matches between MS Word 2007 and AOO Writer
    Given I have access to the sample documents FFCMS2007FFCSW_Comment_fontposition0000.docx and FFCMS2007FFCSW_Comment_fontposition0001.docx from the SVN repository
    When I open the documents in MS Word 2007
    And I open the same documents in AOO Writer
    Then the documents should be opened successfully in AOO
    And the font position of the text in the comments should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1887_Comments_font_size.html
Feature: AOOTest-1887 Comments font size

Scenario: Check OOXML(MS Word) support with feature Comments (font size) in AOO
Given I have an apache.org account
And I have access to the sample document FFCMS2007FFCSW_Comment_fontsize0000.docx from the svn repository
When I open the sample document in MS Word 2007
And I open the same document in AOO
Then the font size of the text in the comment should be the same in AOO Writer as it is in MS Word 2007

# Source: AOOTest-1870_Comments_font_style.html
Feature: AOOTest-1870 Comments font style

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Check OOXML(MS Word) support for comment font style in AOO
    Given I have opened the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx in MS Word 2007
    When I open the document in AOO
    Then the document should open successfully
    And the font style of the text in the comment should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1871_Comments_WordArt.html
Feature: AOOTest-1871 Check OOXML MS Word support with feature Comments WordArt in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify WordArt in comments compatibility between MS Word and AOO
    Given I have the sample document FFCMS2007FFCSW_Comment_forartword0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO
    Then the document should open successfully in AOO
    And the WordArt text in the comment should display the same in AOO Writer as it does in MS Word 2007

# Source: AOOTest-1895_Comments_numbering.html
Feature: AOOTest-1895 Comments numbering

  Scenario: Check OOXML MS Word support with feature Comments numbering in AOO
    Given I have an apache.org account to access sample documents
    When I open the sample document FFCMS2007FFCSW_Comment_numbering0000.docx from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the bullet text in the comments should display the same in AOO Writer as it does in MS Word 2007

