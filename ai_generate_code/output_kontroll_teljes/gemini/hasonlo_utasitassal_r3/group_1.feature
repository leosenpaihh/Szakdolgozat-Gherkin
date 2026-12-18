# Csoport: 1
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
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

Feature: OOXML MS Word compatibility in Apache OpenOffice

Background:
Given I have an Apache account to access test data from SVN

Scenario Outline: Verify <feature_name> compatibility between MS Word 2007 and AOO
Given I have the sample document <file_name> from <svn_path>
When I open the document in MS Word 2007
And I open the same document in AOO
Then the document should be opened successfully in AOO
And the <element_type> display should be identical between MS Word and AOO Writer

Examples:
| feature_name | file_name | svn_path | element_type |
| Character border | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ | character style |
| Character position | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/ | character style |
| Character scale | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/ | character style |
| Character shade | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/ | character style |
| Character space | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/ | character style |
| Font effect | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/ | character style |
| Font name | FFCMS2007FFCSW_CharacterStyle_Font0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/ | character style |
| Font size | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/ | character style |
| Font style | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/ | character style |
| Multiple properties | N/A | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/ | character style |
| Text background color | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color/ | character style |
| Underline color | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/ | character style |
| Underline style | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/ | character style |
| Font color | FFCMS2007FFCSW_CharacterStyle_Font0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/ | character style |
| Text direction | N/A | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/ | character style |
| Columns two and left | FFCMS2007FFCSW_Columns_paragraph0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/ | column preset |
| Page break | FFCMS2007FFCSW_Break_PageBreak0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/ | page |
