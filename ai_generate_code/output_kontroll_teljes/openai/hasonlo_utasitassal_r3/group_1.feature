# Csoport: 1
# Feltetel: hasonlo_utasitassal_r3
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
    Given I have an apache.org account to get a sample document

  Scenario Outline: Check OOXML support for various features in AOO
    Given I open the sample document <document> in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And it displays the same between MS Word and AOO Writer

  Examples:
    | document                                                                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx                                 |
    | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx                                 |
    | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx                                 |
    | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx                                 |
    | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx                                       |
    | FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx                                       |
    | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                                             |
    | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx                                         |
    | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx                                        |
    | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx                                   |
    | FFCMS2007FFCSW_Columns_paragraph0000.docx                                               |
    | FFCMS2007FFCSW_Break_PageBreak0000.docx                                                 |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx                                   |
