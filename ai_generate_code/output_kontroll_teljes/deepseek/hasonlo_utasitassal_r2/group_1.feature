# Csoport: 1
# Feltetel: hasonlo_utasitassal_r2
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

  Scenario Outline: Check OOXML support for <feature> in AOO
    Given an Apache.org account is available to obtain the sample document
    When the sample document <document> from <svn_path> is opened in MS Word 2007
    And the sample document is opened in AOO
    Then the document opens successfully in AOO
    And the <feature> display in AOO Writer is the same as in MS Word

    Examples:
      | feature                | document                                                        | svn_path                                                                                              |
      | Character border       | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/       |
      | Character position     | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/     |
      | Character scale        | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/        |
      | Character shade        | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/      |
      | Character space        | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx        | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/      |
      | Font effect            | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx and FFCMS2007FFCSW_CharacterStyle_FontEffect0010.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/            |
      | Font name              | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/              |
      | Font size              | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx                | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/              |
      | Font style             | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/             |
      | Text background color  | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx         | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color/  |
      | Underline color        | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/        |
      | Underline style        | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx          | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/        |
      | Font color             | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/              |

  Scenario: Check OOXML support for multiple properties in AOO
    Given an Apache.org account is available to obtain the sample document
    When the sample documents from https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/ are opened in MS Word 2007
    And the sample documents are opened in AOO
    Then the documents open successfully in AOO
    And the character styles display in AOO Writer is the same as in MS Word

  Scenario: Check OOXML support for text direction in AOO
    Given an Apache.org account is available to obtain the sample document
    When the sample documents from https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/ are opened in MS Word 2007
    And the sample documents are opened in AOO
    Then the documents open successfully in AOO
    And the character styles display in AOO Writer is the same as in MS Word

  Scenario Outline: Check OOXML support for <feature> in AOO
    Given an Apache.org account is available to obtain the sample document
    When the sample document <document> from <svn_path> is opened in MS Word 2007
    And the sample document is opened in AOO
    Then the document opens successfully in AOO
    And the <display_item> display in AOO Writer is the same as in MS Word

    Examples:
      | feature                    | document                                                | svn_path                                                                                                | display_item   |
      | Columns (two and left)     | FFCMS2007FFCSW_Columns_paragraph0000.docx               | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/                            | column presets |
      | Columns (left)             | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column right               | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column max value           | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with chart          | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with shape          | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with SmartArt       | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with table          | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with picture        | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column with WordArt        | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |
      | Column width and space     | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/         | character styles |

  Scenario: Check OOXML support for page break in AOO
    Given an Apache.org account is available to obtain the sample document
    When the sample document FFCMS2007FFCSW_Break_PageBreak0000.docx from https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break is opened in MS Word 2007
    And the sample document is opened in AOO
    Then the document opens successfully in AOO
    And the page display in AOO Writer is the same as in MS Word
