# Csoport: 1
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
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

Feature: Check OOXML (MS Word) support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check Character border support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Character position support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Character scale support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Character shade support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Character space support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Font effect support
    When I open the sample documents "FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx" and "FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Font name support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_Font0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Font size support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Font style support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check multiple properties support
    When I open the sample documents from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Background color in Text support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Underline style support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Text direction support
    When I open the follow sample documents from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Font color support
    When I open the sample document "FFCMS2007FFCSW_CharacterStyle_Font0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Columns (two and left) support
    When I open the sample document "FFCMS2007FFCSW_Columns_paragraph0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer

  Scenario: Check Page break support
    When I open the sample document "FFCMS2007FFCSW_Break_PageBreak0000.docx" from "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break)" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it displays same between MS Word and AOO Writer
