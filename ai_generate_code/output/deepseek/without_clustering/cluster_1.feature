# Cluster: 1
# AI: DEEPSEEK
# Tesztesetek száma: 27

# Source: AOOTest-1783_Character_border.html
Feature: Character border OOXML support in AOO

Scenario: Check OOXML (MS Word) support for the Character border feature in AOO
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
When I check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1803_Character_position.html
Feature: Check OOXML (MS Word) support with feature Character position in AOO

  Scenario: Verify Character position support with OOXML document
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx is downloaded from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/
    And the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then the document can be opened successfully in AOO
    When the following character styles in step 1 and step 2 are checked
    Then the display in step 2 is the same as the display in step 1
    And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1804_Character_scale.html
Feature: Character scale OOXML support

Scenario: Check OOXML (MS Word) support with feature Character scale in AOO
  Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx is available from svn
  When the document is opened in MS Word 2007
  And the document is opened in AOO
  Then the document can be opened successfully in AOO
  And the character styles display in MS Word 2007 and AOO Writer are the same

# Source: AOOTest-1805_Character_shade.html
Feature: OOXML MS Word character shade support in AOO

Scenario: Check OOXML MS Word support with feature Character shade in AOO
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/ in MS Word 2007
  And the same document is opened in AOO
  Then the document can be opened successfully in AOO
  And the character styles from step 1 and step 2 are checked to see the display in step 2 is the same as the display in step 1
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1806_Character_space.html
Feature: OOXML Character Spacing Support

Scenario: Verify character spacing display matches MS Word 2007
  Given an apache.org account to access the sample document
  When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/ in MS Word 2007
  And I open the same document in AOO
  Then the document can be opened successfully in AOO
  And I check the character styles from the document in MS Word 2007 and AOO Writer
  And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1808_Font_effect.html
Feature: Check OOXML MS Word support for Font effect in AOO

Scenario: Verify Font effect character styles display matches between MS Word 2007 and AOO Writer
  Given an apache.org account is available to get sample documents
  When I open the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/ in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the character styles in the MS Word 2007 document and in the AOO Writer document
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1809_Font_name.html
Feature: Check OOXML MS Word support for Font name in AOO

Scenario: Verify font name character styles are displayed consistently between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/ in MS Word 2007
And I open the same document in AOO
Then the document can be opened successfully in AOO
And I check the character styles from step 1 and step 2 to compare their display
And the display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-1810_Font_size.html
Feature: OOXML Font size support

Scenario: Check OOXML MS Word support with feature Font size in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx is opened in MS Word 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/
And the same document is opened in AOO
Then it can be opened successfully
And the character styles checked in step 1 and step 2 display the same between MS Word and AOO Writer

# Source: AOOTest-1811_Font_style.html
Feature: OOXML MS Word Font Style support in AOO

Scenario: Verify Font style feature from OOXML MS Word document displays correctly in AOO Writer
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/ in MS Word 2007
  And the same document is opened in AOO
  Then it can be opened successfully
  When the character styles from step 1 and step 2 are checked
  Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1812_Multiple_properties.html
Feature: Check OOXML (MS Word) support with multiple properties in AOO

  Scenario: Verify multiple properties in OOXML document opened in AOO matches MS Word
    Given an apache.org account is available to get the sample document
    When I open the following sample documents from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the following character styles in step 1 and step 2
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1813_Text_background_color.html
Feature: OOXML MS Word support for background color in text

Scenario: Verify background color in text displays consistently between MS Word 2007 and AOO Writer
Given a user with an apache.org account to obtain the sample document
When the user opens the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color in MS Word 2007
And the user opens the same document in AOO
Then the document can be opened successfully in AOO
And the character styles checked in the MS Word 2007 document display the same in AOO Writer as in MS Word 2007

# Source: AOOTest-1827_Column_right.html
Feature: Check OOXML (MS Word) support with feature Underline style in AOO

  Scenario: Verify character styles display consistently between MS Word 2007 and AOO Writer
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
    And the same sample document is opened in AOO
    Then the document can be opened successfully in AOO
    And the character styles in MS Word 2007 display is the same as the display in AOO Writer

# Source: AOOTest-1815_Underline_color.html
Feature: OOXML Underline Color Support

Scenario: Check OOXML MS Word support with feature Underline color in AOO
Given an apache.org account is available to get sample document
When opening the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx from svn in MS Word 2007
And opening it in AOO
Then it can be opened successfully
And the character styles in step 1 and step 2 display the same between MS Word and AOO Writer

# Source: AOOTest-1816_Underline_style.html
Feature: OOXML MS Word support for Underline style in AOO

Scenario: Verify Underline style support with OOXML document in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx is opened in MS Word 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/
And the same document is opened in AOO
Then it can be opened successfully in AOO
When the character styles from MS Word display are checked against the AOO Writer display
Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1825_Columns_two_and_left.html
Feature: Check OOXML MS Word support with feature Columns (two and left) in AOO

Scenario: Verify Columns (two and left) display matches between MS Word 2007 and AOO Writer
  Given apache.org account is available to get sample document
  When Open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the following column presets in step 1 and step 2
  Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1826_Columns_left.html
Feature: Check OOXML (MS Word) support for Character Border feature in AOO

Scenario: Verify character border display matches between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And the same document is opened in AOO
Then the document can be opened successfully in AOO
And the character styles checked in MS Word 2007 and AOO Writer display the same between both applications

# Source: AOOTest-1828_Column_maxValue.html
Feature: OOXML MS Word character border support in AOO

Scenario: Check OOXML MS Word support for character border style in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And the same document is opened in AOO
Then it can be opened successfully in AOO
And the character styles checked in MS Word 2007 and AOO Writer display the same in both applications

# Source: AOOTest-1829_Column_with_chart.html
Feature: Check OOXML MS Word support with feature Underline style in AOO

Background:
Given apache.org account is available to get sample document

Scenario: Verify character styles display matches between MS Word 2007 and AOO Writer
Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
And the sample document displays character styles as shown in screenshot FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg
When the same document is opened in AOO
Then it can be opened successfully
And the character styles display in AOO Writer is the same as the display in MS Word 2007

# Source: AOOTest-1830_Column_with_shape.html
Feature: OOXML MS Word support for Underline style in AOO

Scenario: Verify character border display matches between MS Word 2007 and AOO Writer
Given a user has an apache.org account to get the sample document
When the user opens the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ in MS Word 2007
And the user opens the same document in AOO
Then the document can be opened successfully in AOO
And the character styles displayed in AOO Writer are the same as those displayed in MS Word 2007

# Source: AOOTest-1831_Column_with_SmartArt.html
Feature: OOXML MS Word support for Underline style in AOO

Scenario: Check OOXML MS Word support with feature Underline style in AOO
Given apache.org account to get sample document
When Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
And Open it in AOO
Then It can be opened successfully
When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1832_Column_with_table.html
Feature: OOXML MS Word support for Underline style in AOO

Scenario: Verify character border styles display consistently between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/
When the same document is opened in AOO
Then it can be opened successfully
And the character styles checked in MS Word 2007 display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1833_Column_with_picture.html
Feature: OOXML MS Word support for Underline style character border

Scenario: Check character style character border display consistency between MS Word 2007 and AOO
Given an apache.org account is available to get sample document
When the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ in MS Word 2007
And the same document is opened in AOO
Then it can be opened successfully in AOO
And the character styles checked in MS Word 2007 and AOO Writer display the same between MS Word and AOO Writer

# Source: AOOTest-1834_Column_with_WordArt.html
Feature: OOXML MS Word character border support in AOO

Scenario: Check OOXML MS Word support with character border style in AOO
Given a sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/
When the sample document is opened in MS Word 2007
And the sample document is opened in AOO
Then the document can be opened successfully in AOO
And the character styles displayed in MS Word 2007 are checked
And the character styles displayed in AOO Writer are checked
And the display in AOO Writer is the same as the display in MS Word 2007

# Source: AOOTest-1835_Column_width_and_space.html
Feature: Check OOXML (MS Word) support with feature Underline style in AOO

  Scenario: Verify character border display consistency between MS Word 2007 and AOO Writer
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    Then it can be opened successfully in MS Word 2007
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in AOO
    Then it can be opened successfully in AOO
    When I check the character styles in MS Word 2007 and in AOO Writer
    Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1781_Page_Break.html
Feature: OOXML MS Word Page Break Support

Scenario: Verify page break display between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007
And I open the same document in AOO
Then it can be opened successfully in AOO
And the page display in AOO Writer is the same as the display in MS Word 2007

# Source: AOOTest-1814_Text_direction.html
Feature: Text direction OOXML support

Scenario: Check OOXML (MS Word) support with feature Text direction in AOO
Given an apache.org account is available to get sample document
When open the sample documents from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/) in MS Word 2007
And open it in AOO
Then it can be opened successfully
And check the character styles in step 1 and step 2
Then it displays same between MS Word and AOO Writer

# Source: AOOTest-1807_Font_color.html
Feature: Check OOXML (MS Word) support with feature Font color in AOO

Scenario: Verify font color character styles display consistently between MS Word 2007 and AOO Writer
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/ in MS Word 2007
Then the document can be opened successfully
When I open it in AOO
Then it can be opened successfully
And I check the character styles from step 1 and step 2
Then it displays the same between MS Word and AOO Writer

