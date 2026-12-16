# Cluster: 1
# AI: OPENAI
# Tesztesetek száma: 27

# Source: AOOTest-1783_Character_border.html
Feature: Check OOXML (MS Word) support with feature Character border in AOO

Background:
  Given I have an apache.org account to get a sample document

Scenario: Verify character border support in AOO
  Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn
  When I open it in MS Word 2007
  Then it should be opened successfully
  When I open it in AOO
  Then it should be opened successfully
  And I check the character styles in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1803_Character_position.html
Feature: Check OOXML (MS Word) support with feature Character position in AOO

  Background: 
    Given the user has an apache.org account to get the sample document

  Scenario: Verify character position support
    Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the character styles in MS Word and AOO Writer display the same

# Source: AOOTest-1804_Character_scale.html
Feature: Check OOXML (MS Word) support with feature Character scale in AOO

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify character scale support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx" from the SVN link "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the character styles in both MS Word and AOO
    Then the display is the same between MS Word and AOO Writer

# Source: AOOTest-1805_Character_shade.html
Feature: Check OOXML (MS Word) support with feature Character shade in AOO

  Background: 
    Given I have an apache.org account to get the sample document

  Scenario: Verify character shade display in AOO and MS Word
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the character styles from step 1 and step 2
    Then the display in step 2 is the same as the display in step 1

# Source: AOOTest-1806_Character_space.html
Feature: Check OOXML(MS Word) support with feature Character space

Background:
  Given I have an apache.org account to get a sample document

Scenario: Verify character space support in AOO
  When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx" from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/" in MS Word 2007
  And I open the same document in AOO
  Then it should be opened successfully in AOO
  And I check the character styles in both MS Word and AOO
  Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1808_Font_effect.html
Feature: Check OOXML (MS Word) support with feature Font effect in AOO

Background: 
  Given the user has an apache.org account to access sample documents

Scenario: Validate font effect support in AOO
  Given the user opens the sample document "FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx" in MS Word 2007
  And the user opens the sample document "FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx" in MS Word 2007
  When the user opens "FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx" in AOO
  Then it should be opened successfully
  When the user checks the character styles in both MS Word and AOO
  Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1809_Font_name.html
Feature: Check OOXML (MS Word) support with feature Font name

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Validate font name support in AOO
    When the user opens the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx in MS Word 2007
    Then the user should see the document opened successfully
    When the user opens the same document in AOO
    Then the user should see the document opened successfully
    And the character styles displayed in AOO should match the character styles displayed in MS Word

# Source: AOOTest-1810_Font_size.html
Feature: Check OOXML (MS Word) support with feature Font size in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify font size support in AOO
  When I open the sample document "FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx" from svn 
  And I open it in MS Word 2007
  Then it should be opened successfully
  When I open the same document in AOO
  Then it should be opened successfully
  And I check the character styles between the two applications
  Then the display in AOO should be the same as the display in MS Word

# Source: AOOTest-1811_Font_style.html
Feature: Check OOXML (MS Word) support with feature Font style in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify Font style support in AOO
  When I open the sample document "FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx" in MS Word 2007
  Then the document should open successfully
  When I open the same document in AOO
  Then it can be opened successfully
  Then I check the character styles from step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1812_Multiple_properties.html
Feature: Check OOXML (MS Word) support with multiple properties in AOO

  Background:
    Given the user has an apache.org account
    And the user has access to the sample documents

  Scenario: Open and check multiple properties in OOXML documents
    When the user opens the sample documents from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/" in MS Word 2007
    And the user opens the same document in AOO
    Then the document should be opened successfully in AOO
    And the character styles in MS Word should display the same as in AOO Writer

# Source: AOOTest-1813_Text_background_color.html
Feature: Check OOXML (MS Word) support with feature Background color in Text

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify background color in text for OOXML documents
    Given I open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    When I check the following character styles in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1
    And it displays the same between MS Word and AOO Writer

# Source: AOOTest-1827_Column_right.html
Feature: Check OOXML Support with Underline Style

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify character style display for Underline style in AOO
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the character styles in both step 1 and step 2
    Then the display in step 2 is the same as the display in step 1

# Source: AOOTest-1815_Underline_color.html
Feature: Check OOXML(MS Word) support with feature Underline color in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Underline color support in AOO
  Given I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/) in MS Word 2007
  When I open the same document in AOO
  Then it can be opened successfully
  And I check the character styles in both MS Word and AOO Writer
  Then the display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-1816_Underline_style.html
Feature: Check OOXML (MS Word) support with feature Underline style in AOO

Background: 
  Given I have an apache.org account to get a sample document

Scenario: Validate underline style support in AOO
  When I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/) in MS Word 2007
  And I open it in AOO
  Then it can be opened successfully
  And I check the character styles to see if the display is the same between MS Word and AOO Writer
  Then it displays the same between MS Word and AOO Writer

# Source: AOOTest-1825_Columns_two_and_left.html
Feature: Check OOXML(MS Word) support with feature Columns (two and left) in AOO

Background: 
  Given I have an apache.org account to get a sample document

Scenario: Verify column display consistency between MS Word and AOO Writer
  When I open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) in MS Word 2007
  Then it should be opened successfully
  And I check the following column presets in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1
  And it should display the same between MS Word and AOO Writer

# Source: AOOTest-1826_Columns_left.html
Feature: Check OOXML(MS Word) support with feature Columns (left) in AOO

Background:
  Given I have an apache.org account to get a sample document

Scenario: Verify character styles in AOO and MS Word
  Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
  When I open the document in AOO
  Then it can be opened successfully
  And I check the character styles in MS Word and AOO Writer
  Then the display is the same between MS Word and AOO Writer

# Source: AOOTest-1828_Column_maxValue.html
Feature: Check OOXML (MS Word) support with Underline style in AOO

Background: 
    Given I have an apache.org account to get the sample document

Scenario: Verify character style display consistency between MS Word and AOO
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
    When I open the document in AOO
    Then it should open successfully
    And I check the character styles in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1829_Column_with_chart.html
Feature: Check OOXML support with Underline style in AOO

  Background:
    Given I have an apache.org account

  Scenario: Verify character styles display consistency
    Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
    And I have a screenshot "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg"
    When I open the document in AOO
    Then it can be opened successfully
    And I check the character styles from MS Word and AOO
    Then the display is the same between MS Word and AOO Writer

# Source: AOOTest-1830_Column_with_shape.html
Feature: Check OOXML (MS Word) support with Underline style in Apache OpenOffice

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Underline style in character styles
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the character styles in both documents
    Then the display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-1831_Column_with_SmartArt.html
Feature: Check OOXML (MS Word) Support with Underline Style in AOO

Background:
    Given I have an apache.org account to get a sample document

Scenario: Verify character style display consistency between MS Word and AOO Writer
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
    And I view the document
    Then I should see it can be opened successfully in MS Word
    When I open the same document in AOO
    Then I should see it can be opened successfully in AOO
    When I check the character styles in step 1 and step 2
    Then I should see the display in step 2 is the same with the display in step 1

# Source: AOOTest-1832_Column_with_table.html
Feature: Check OOXML (MS Word) support with Underline style in AOO

Background: 
  Given I have an apache.org account to get a sample document

Scenario: Verify Underline style consistency between MS Word and AOO Writer
  Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
  And I take a screenshot of the document
  When I open the same document in AOO Writer
  Then it should be opened successfully
  And the character styles in both documents should display the same

# Source: AOOTest-1833_Column_with_picture.html
Feature: Check OOXML(MS Word) support with feature Underline style in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Validate character style display consistency between MS Word and AOO
  Given the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" is opened in MS Word 2007
  When the user opens the document in AOO
  Then the document should open successfully
  When the user checks the character styles in both applications
  Then the display in AOO should be the same as in MS Word

# Source: AOOTest-1834_Column_with_WordArt.html
Feature: Check OOXML Support with Underline Style in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify character styles display consistency between MS Word and AOO Writer
  When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" in MS Word 2007
  And I check the following character styles
  Then the display in AOO Writer should be the same as in MS Word

# Source: AOOTest-1835_Column_width_and_space.html
Feature: Check OOXML(MS Word) support with Underline style in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify character styles display consistency between MS Word and AOO
  Given I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/" in MS Word 2007
  When I take a screenshot of the document
  And I open the same document in AOO
  Then it should open successfully
  And the character styles in MS Word should display the same as in AOO Writer

# Source: AOOTest-1781_Page_Break.html
Feature: Check OOXML support with Page Break feature in AOO

  Background:
    Given the user has an apache.org account to get the sample document

  Scenario: Verify Page Break feature in MS Word and AOO
    Given the user opens the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007
    When the user opens the document in AOO
    Then the document should be opened successfully
    And the user checks the page in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1814_Text_direction.html
Feature: Check OOXML (MS Word) support with feature Text direction in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify text direction support in AOO
  When I open the sample document from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/" in MS Word 2007
  Then it should open successfully
  When I open the same document in AOO
  Then it should open successfully
  And I check the character styles in both documents
  Then the display in AOO should be the same as in MS Word

# Source: AOOTest-1807_Font_color.html
Feature: Check OOXML (MS Word) support with feature Font color in AOO

  Background: 
    Given the user has an apache.org account to access the sample document

  Scenario: Verify font color support
    When the user opens the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/) in MS Word 2007
    And the user opens the same document in AOO
    Then the document should be opened successfully in AOO
    And the character styles displayed in MS Word should be the same as displayed in AOO Writer

