# Csoport: 1
# Feltetel: hasonlo_utasitassal_r3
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

Feature: OOXML MS Word support in AOO Writer

  Scenario Outline: Check OOXML support for character and paragraph formatting features
    Given the user has an apache.org account to get the sample document
    And the sample document "<document>" is opened in MS Word 2007
    When the sample document is opened in AOO Writer
    Then it can be opened successfully
    And the display in AOO Writer is the same as in MS Word 2007

    Examples:
      | feature | document |
      | Character border | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |
      | Character position | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx |
      | Character scale | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx |
      | Character shade | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx |
      | Character space | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx |
      | Font name | FFCMS2007FFCSW_CharacterStyle_Font0000.docx |
      | Font size | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx |
      | Font style | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx |
      | Text background color | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx |
      | Underline color | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx |
      | Underline style | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx |
      | Font color | FFCMS2007FFCSW_CharacterStyle_Font0000.docx |
      | Page break | FFCMS2007FFCSW_Break_PageBreak0000.docx |

  Scenario Outline: Check OOXML support for multi-document character formatting features
    Given the user has an apache.org account to get the sample documents
    And the sample documents "<documents>" are opened in MS Word 2007
    When the sample documents are opened in AOO Writer
    Then they can be opened successfully
    And the display in AOO Writer is the same as in MS Word 2007

    Examples:
      | feature | documents |
      | Font effect | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx |
      | Multiple properties | the sample documents from svn ooxml/MS_Word_2007/character/multiple_properties |
      | Text direction | the sample documents from svn ooxml/MS_Word_2007/character/text_direction |

  Scenario: Check OOXML support for Columns (two and left)
    Given the user has an apache.org account to get the sample document
    And the sample document "FFCMS2007FFCSW_Columns_paragraph0000.docx" is opened in MS Word 2007
    When the sample document is opened in AOO Writer
    Then it can be opened successfully
    And the column presets in AOO Writer are the same as in MS Word 2007

  Scenario Outline: Check OOXML support for column features
    Given the user has an apache.org account to get the sample document
    And the sample document "FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx" is opened in MS Word 2007
    When the sample document is opened in AOO Writer
    Then it can be opened successfully
    And the display in AOO Writer is the same as in MS Word 2007

    Examples:
      | feature |
      | Columns (left) |
      | Column max value |
      | Column with chart |
      | Column with shape |
      | Column with SmartArt |
      | Column with table |
      | Column with picture |
      | Column with WordArt |
      | Column width and space |
