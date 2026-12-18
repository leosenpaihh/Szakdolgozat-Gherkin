# Csoport: 1
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1783_Character_border.html
# Teszt: AOOTest-1803_Character_position.html
# Teszt: AOOTest-1804_Character_scale.html
# Teszt: AOOTest-1805_Character_shade.html
# Teszt: AOOTest-1806_Character_space.html
# Teszt: AOOTest-1808_Font_effect.html
# Teszt: AOOTest-1809_Font_name.html
# Teszt: AOOTest-1810_Font_size.html
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-1812_Multiple_properties.html
# Teszt: AOOTest-1813_Text_background_color.html
# Teszt: AOOTest-1827_Column_right.html
# Teszt: AOOTest-1815_Underline_color.html
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1826_Columns_left.html
# Teszt: AOOTest-1828_Column_maxValue.html
# Teszt: AOOTest-1829_Column_with_chart.html
# Teszt: AOOTest-1830_Column_with_shape.html
# Teszt: AOOTest-1831_Column_with_SmartArt.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-1833_Column_with_picture.html
# Teszt: AOOTest-1834_Column_with_WordArt.html
# Teszt: AOOTest-1835_Column_width_and_space.html
# Teszt: AOOTest-1781_Page_Break.html
# Teszt: AOOTest-1814_Text_direction.html
# Teszt: AOOTest-1807_Font_color.html

Feature: OOXML MS Word support in AOO

Scenario: AOOTest-1783 Character border
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1803 Character position
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1804 Character scale
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1805 Character shade
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1806 Character space
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1808 Font effect
Given an apache.org account is available to get the sample document
When I open the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1809 Font name
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1810 Font size
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1811 Font style
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1812 Multiple properties
Given an apache.org account is available to get the sample document
When I open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1813 Text background color
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1827 Column right
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1815 Underline color
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1816 Underline style
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1825 Columns two and left
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the column presets in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1826 Columns left
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1828 Column maxValue
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1829 Column with chart
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1830 Column with shape
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1831 Column with SmartArt
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1832 Column with table
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1833 Column with picture
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1834 Column with WordArt
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1835 Column width and space
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1781 Page Break
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the page in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1814 Text direction
Given an apache.org account is available to get the sample document
When I open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1807 Font color
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/) in MS Word 2007
And I open it in AOO
Then it can be opened successfully
And I check the character styles in step 1 and step 2 to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer
