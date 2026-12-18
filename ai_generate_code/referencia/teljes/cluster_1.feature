# Cluster: 1
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 27

Feature: Cluster 1

# Source: AOOTest-1783_Character_border.html
    Scenario: AOOTest-1783 Character border
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1803_Character_position.html
    Scenario: AOOTest-1803 Character position
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1804_Character_scale.html
    Scenario: AOOTest-1804 Character scale
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1805_Character_shade.html
    Scenario: AOOTest-1805 Character shade
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.jpg
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1806_Character_space.html
    Scenario: AOOTest-1806 Character space
        Given Open the sample documentFFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1808_Font_effect.html
    Scenario: AOOTest-1808 Font effect
        Given Open the sample documents FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/) in MS Word 2007 (see attached screenshots: FFCMS2007FFCSW_CharacterStyle_FontEffect0000.jpg and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1809_Font_name.html
    Scenario: AOOTest-1809 Font name
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_Font0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1810_Font_size.html
    Scenario: AOOTest-1810 Font size
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_FontSize0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1811_Font_style.html
    Scenario: AOOTest-1811 Font style
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_FontStyle0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1812_Multiple_properties.html
    Scenario: AOOTest-1812 Multiple properties
        Given Open the following sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/) in MS Word 2007 (see below attached screenshots )
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1813_Text_background_color.html
    Scenario: AOOTest-1813 Text background color
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1827_Column_right.html
    Scenario: AOOTest-1827 Column right
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1815_Underline_color.html
    Scenario: AOOTest-1815 Underline color
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_underlineColor0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1816_Underline_style.html
    Scenario: AOOTest-1816 Underline style
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1825_Columns_two_and_left.html
    Scenario: AOOTest-1825 Columns two and left
        Given Open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Columns_paragraph0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following column presets in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1826_Columns_left.html
    Scenario: AOOTest-1826 Columns left
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1828_Column_maxValue.html
    Scenario: AOOTest-1828 Column maxValue
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1829_Column_with_chart.html
    Scenario: AOOTest-1829 Column with chart
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1830_Column_with_shape.html
    Scenario: AOOTest-1830 Column with shape
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1831_Column_with_SmartArt.html
    Scenario: AOOTest-1831 Column with SmartArt
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1832_Column_with_table.html
    Scenario: AOOTest-1832 Column with table
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1833_Column_with_picture.html
    Scenario: AOOTest-1833 Column with picture
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1834_Column_with_WordArt.html
    Scenario: AOOTest-1834 Column with WordArt
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1835_Column_width_and_space.html
    Scenario: AOOTest-1835 Column width and space
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1781_Page_Break.html
    Scenario: AOOTest-1781 Page Break
        Given Open the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Break_PageBreak0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the page in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1814_Text_direction.html
    Scenario: AOOTest-1814 Text direction
        Given Open the follow sample documents from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/) in MS Word 2007 (see attached screenshots)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1807_Font_color.html
    Scenario: AOOTest-1807 Font color
        Given Open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_CharacterStyle_Font0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following character styles in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer
