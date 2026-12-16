# Cluster: 1
# AI: GEMINI
# Tesztesetek száma: 27

# Source: AOOTest-1783_Character_border.html
Feature: AOOTest-1783 Character border

Scenario: Check OOXML(MS Word) support with feature Character border in AOO
  Given I have an apache.org account to access the sample document
  And I have the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn
  When I open the document in MS Word 2007
  And I open the document in AOO Writer
  Then the document should be opened successfully in AOO
  And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1803_Character_position.html
Feature: AOOTest-1803 Character position

Background:
Given I have an apache.org account to access sample documents

Scenario: Check OOXML(MS Word) support with feature Character position in AOO
Given I have opened the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx in MS Word 2007
When I open the document in AOO
Then it is opened successfully
And the character styles display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1804_Character_scale.html
Feature: Character scale support in AOO for OOXML documents

  Scenario: Verify OOXML Character scale rendering compatibility
    Given I have an apache.org account to access the sample document repository
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1805_Character_shade.html
Feature: OOXML Character shade support in AOO

  Scenario: Verify character shading consistency between MS Word 2007 and AOO
    Given the user has an apache.org account
    And the user has downloaded the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx from the SVN repository
    When the user opens the document in MS Word 2007
    And the user opens the same document in AOO
    Then the document should open successfully in AOO
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1806_Character_space.html
Feature: AOOTest-1806_Character_space

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML MS Word support with feature Character space in AOO
    Given I have the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1808_Font_effect.html
Feature: OOXML MS Word Font effect support in AOO

  Scenario Outline: Verify font effect consistency between MS Word and AOO
    Given I have access to the sample document "<filename>" from the svn repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the display of the character styles in AOO Writer should be the same as in MS Word 2007

    Examples:
      | filename                                      |
      | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx |
      | FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx |

# Source: AOOTest-1809_Font_name.html
Feature: Font name support in Apache OpenOffice

Background:
Given I have an Apache OpenOffice account
And I have access to the SVN repository for OOXML test data

Scenario: Check OOXML font name support for MS Word 2007 documents
Given I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from the SVN repository in MS Word 2007
When I open the same document in AOO
Then it should open successfully
And the character styles displayed in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1810_Font_size.html
Feature: OOXML MS Word Font size support in AOO

  Scenario: Check Font size consistency between MS Word and AOO
    Given I have an apache.org account to access the test data
    And I have the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx from the SVN repository
    When I open the sample document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should be opened successfully in AOO Writer
    And the display of character styles including font size in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1811_Font_style.html
Feature: OOXML Font style support in AOO

  Scenario: Verify Font style consistency between MS Word 2007 and AOO Writer
    Given I have access to the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx from the Apache OpenOffice test repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO Writer
    And the character styles displayed in AOO Writer should be identical to the display in MS Word 2007

# Source: AOOTest-1812_Multiple_properties.html
Feature: AOOTest-1812 Multiple properties support in AOO

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario Outline: Check OOXML(MS Word) support with multiple properties
    Given I open the sample document from "<url>" in MS Word 2007
    When I open the same document in AOO
    Then it should open successfully
    And the character styles displayed in AOO should match the display in MS Word 2007

    Examples:
      | url |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/ |

# Source: AOOTest-1813_Text_background_color.html
Feature: Check OOXML(MS Word) support with feature Background color in Text, in AOO

Background:
Given I have an apache.org account to access the sample document

Scenario: Verify text background color rendering between MS Word and AOO
Given I open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn in MS Word 2007
When I open the document in AOO
Then the document should be opened successfully
And the character styles should display the same background color in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1827_Column_right.html
Feature: Check OOXML(MS Word) support with feature Underline style in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Underline style consistency between MS Word and AOO
    Given I download the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
    When I open the sample document in MS Word 2007
    And I open the same document in AOO
    Then AOO should open the document successfully
    And the character styles displayed in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1815_Underline_color.html
Feature: Underline color support in OOXML

Scenario: Verify underline color consistency between MS Word and AOO Writer
Given I have an apache.org account
And I download the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx from the SVN repository
When I open the document in MS Word 2007
And I open the same document in AOO Writer
Then the document should open successfully in AOO Writer
And the underline color character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1816_Underline_style.html
Feature: Underline style support in AOO for OOXML documents

Scenario: Verify Underline style consistency between MS Word 2007 and AOO
  Given I have access to the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx from the Apache SVN repository
  When I open the document in MS Word 2007
  And I open the same document in AOO Writer
  Then the document should be opened successfully in AOO Writer
  And the character styles, specifically the underline style, should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1825_Columns_two_and_left.html
Feature: OOXML MS Word support for Columns two and left

Background:
Given I have an Apache OpenOffice account
And I have access to the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx from the SVN repository

Scenario: Check OOXML MS Word support with feature Columns two and left in AOO
Given I open the document FFCMS2007FFCSW_Columns_paragraph0000.docx in MS Word 2007
When I open the document in AOO
Then the document is opened successfully
And the column presets display in AOO matches the display in MS Word 2007

# Source: AOOTest-1826_Columns_left.html
Feature: OOXML MS Word support with Columns (left)

  Scenario: Check OOXML(MS Word) support with feature Columns (left) in AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1828_Column_maxValue.html
Feature: OOXML MS Word compatibility for character styles

  Background:
    Given I have an apache.org account to access the test data repository
    And the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is available from the SVN repository

  Scenario: Verify character style display consistency between MS Word and AOO
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    When I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1829_Column_with_chart.html
Feature: Check OOXML(MS Word) support with feature Underline style, in AOO

Scenario: Verify character style display consistency between MS Word 2007 and AOO Writer
  Given I have access to the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
  When I open the document in MS Word 2007
  And I open the document in AOO Writer
  Then the document should open successfully in AOO Writer
  And the character styles displayed in AOO Writer should be identical to the styles displayed in MS Word 2007

# Source: AOOTest-1830_Column_with_shape.html
Feature: AOOTest-1830_Column_with_shape.html - Check OOXML(MS Word) support with feature Underline style, in AOO

Background:
Given I have an apache.org account to access the sample document

Scenario: Verify OOXML character style and border consistency between MS Word and AOO Writer
Given I have the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
When I open the document in MS Word 2007
And I open the document in AOO Writer
Then the document should be opened successfully in AOO Writer
And the character styles and borders displayed in AOO Writer should be the same as those displayed in MS Word 2007

# Source: AOOTest-1831_Column_with_SmartArt.html
Feature: OOXML MS Word support for Underline style in AOO

  Scenario: Check OOXML MS Word support for character styles with Underline style
    Given I have an apache.org account to access the test data repository
    And I have retrieved the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should be opened successfully in AOO Writer
    And the character styles, specifically the underline style, should display identically in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1832_Column_with_table.html
Feature: OOXML MS Word support for character styles in AOO

  Scenario: Verify Underline style and character borders in AOO
    Given I have an apache.org account to access the test data
    And I have the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should be opened successfully in AOO
    And the character styles, including Underline and character borders, should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1833_Column_with_picture.html
Feature: OOXML MS Word support for character styles

  Scenario: Verify character border style compatibility in AOO
    Given I have an apache.org account to access sample documents
    And I have downloaded the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO Writer
    Then the character styles displayed in AOO Writer should match the character styles displayed in MS Word 2007

# Source: AOOTest-1834_Column_with_WordArt.html
Feature: Check OOXML(MS Word) support with feature Underline style in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify character styles between MS Word 2007 and AOO Writer
    Given I have downloaded the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the svn repository
    When I open the sample document in MS Word 2007
    And I open the same sample document in AOO Writer
    Then the document should be opened successfully in AOO
    And the display of character styles in AOO Writer should be the same as the display in MS Word 2007

# Source: AOOTest-1835_Column_width_and_space.html
Feature: OOXML MS Word support for character styles

  Scenario: Verify character styles consistency between MS Word and AOO Writer
    Given I have an apache.org account to access the sample document
    When I open the document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from the SVN repository in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO Writer
    And the character styles should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1781_Page_Break.html
Feature: AOOTest-1781 Page Break support in AOO

  Scenario: Verify Page break support for OOXML documents in AOO
    Given I have an apache.org account to access the test repository
    And I have downloaded the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the page layout display in AOO Writer should match the display in MS Word 2007

# Source: AOOTest-1814_Text_direction.html
Feature: OOXML MS Word Text direction support in AOO

  Scenario: Verify Text direction feature compatibility between MS Word and AOO
    Given I have an apache.org account to access the sample documents
    When I open the sample document from the SVN repository in MS Word 2007
    And I open the same document in AOO
    Then the document should be opened successfully
    And the character styles should display identically in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1807_Font_color.html
Feature: Check OOXML(MS Word) support with feature Font color in AOO

  Scenario: Verify font color consistency between MS Word 2007 and AOO Writer
    Given the user has an apache.org account to access the test data
    And the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx is retrieved from the SVN repository
    When the document is opened in MS Word 2007
    And the document is opened in AOO Writer
    Then the document should be opened successfully in AOO
    And the character styles and font colors in AOO Writer must match the display in MS Word 2007

