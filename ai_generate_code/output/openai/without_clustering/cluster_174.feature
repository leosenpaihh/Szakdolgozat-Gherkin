# Cluster: 174
# AI: OPENAI
# Tesztesetek száma: 7

# Source: AOOTest-1867_Comments_bullet.html
Feature: Check OOXML (MS Word) support with feature Comments (bullet) in AOO

Background: 
  Given the user has an apache.org account to get a sample document

Scenario: Verify bullet comments display consistency between MS Word and AOO
  When the user opens the sample document "FFCMS2007FFCSW_Comment_bullets0000.docx" from svn in MS Word 2007
  And the user opens the same document in AOO
  Then it can be opened successfully in AOO
  And the bullet text in comments should display the same between MS Word and AOO Writer

# Source: AOOTest-1868_Comments_font_effect.html
Feature: Check OOXML (MS Word) support with feature Comments (font effect) in AOO

Background: 
  Given the user has an apache.org account to get the sample document

Scenario: Verify font effect in comments
  When the user opens the sample document from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
  And the user opens the same document in AOO
  Then the document can be opened successfully
  And the font effect of text in comment in MS Word and AOO Writer displays the same

# Source: AOOTest-1869_Comments_font_position.html
Feature: Check OOXML (MS Word) support with feature Comments (font position) in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify font position of comments in OOXML documents
    When I open the sample document "FFCMS2007FFCSW_Comment_fontposition0000.docx" in MS Word 2007
    And I open the sample document "FFCMS2007FFCSW_Comment_fontposition0001.docx" in MS Word 2007
    Then the documents should be opened successfully in MS Word
    When I open the document "FFCMS2007FFCSW_Comment_fontposition0000.docx" in AOO
    Then the document should be opened successfully in AOO
    When I check the font position of text in comment between step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1887_Comments_font_size.html
Feature: Check OOXML(MS Word) support with feature Comments (font size)

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify font size display in comments
    When I open the sample document "FFCMS2007FFCSW_Comment_fontsize0000.docx" in MS Word 2007
    And I open the same document in AOO
    Then it should open successfully in AOO
    And I check the font size of text in the comment in both MS Word and AOO
    Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1870_Comments_font_style.html
Feature: Check OOXML (MS Word) support with feature Comments (font style) in AOO

Background: 
  Given the user has an apache.org account to access sample documents

Scenario: Validate font style consistency in comments
  Given the sample document "FFCMS2007FFCSW_Comment_fontstyle0000.docx" is opened in MS Word 2007
  When the document is opened in AOO
  Then it should be opened successfully
  And the font style of text in comments should display the same in both MS Word and AOO Writer

# Source: AOOTest-1871_Comments_WordArt.html
Feature: Check OOXML (MS Word) support with feature Comments (WordArt) in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify WordArt text in comments
  When I open the sample document FFCMS2007FFCSW_Comment_forartword0000.docx in MS Word 2007
  And I view the document
  Then it should be opened successfully
  When I open the same document in AOO
  Then it should be opened successfully
  When I check the WordArt text in comments in both MS Word and AOO
  Then it should display the same between MS Word and AOO Writer

# Source: AOOTest-1895_Comments_numbering.html
Feature: Check OOXML (MS Word) support with feature Comments (numbering) in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify Comments numbering support
  Given the sample document "FFCMS2007FFCSW_Comment_numbering0000.docx" is opened in MS Word 2007
  When the document is opened in AOO
  Then it should be opened successfully
  And the bullet text in comments from step 1 should display the same in step 2
  Then the display should be the same between MS Word and AOO Writer

