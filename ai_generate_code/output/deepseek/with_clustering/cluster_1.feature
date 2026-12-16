# Cluster: 1
# AI: DEEPSEEK
# Tesztesetek száma: 27

Feature: OOXML MS Word character and column formatting support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Verify OOXML character and column features display consistently between MS Word and AOO Writer
    Given the sample document "<document>" from svn "<svn_path>" is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the "<feature>" display in AOO Writer is the same as in MS Word

    Examples:
      | document                                                    | svn_path                                                                              | feature              |
      | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/      | character border     |
      | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx    | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/    | character position   |
      | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/       | character scale      |
      | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/     | character shading    |
      | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/     | character spacing    |
      | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx           | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/         | font effect          |
      | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                 | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/           | font name            |
      | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx             | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/           | font size            |
      | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx            | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/          | font style           |
      | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color/ | text background color |
      | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/      | underline color      |
      | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx       | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/      | underline style      |
      | FFCMS2007FFCSW_Columns_paragraph0000.docx                   | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/                       | columns two and left |
      | FFCMS2007FFCSW_Break_PageBreak0000.docx                     | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/            | page break           |

  Scenario: Verify OOXML multiple properties display consistently between MS Word and AOO Writer
    Given the multiple properties sample documents from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/" are opened in MS Word 2007
    When the documents are opened in AOO
    Then they can be opened successfully
    And the character styles display in AOO Writer is the same as in MS Word

  Scenario: Verify OOXML text direction display consistently between MS Word and AOO Writer
    Given the text direction sample documents from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/" are opened in MS Word 2007
    When the documents are opened in AOO
    Then they can be opened successfully
    And the character styles display in AOO Writer is the same as in MS Word

  Scenario: Verify OOXML font color display consistently between MS Word and AOO Writer
    Given the sample document "FFCMS2007FFCSW_CharacterStyle_Font0000.docx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/" is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the font color display in AOO Writer is the same as in MS Word