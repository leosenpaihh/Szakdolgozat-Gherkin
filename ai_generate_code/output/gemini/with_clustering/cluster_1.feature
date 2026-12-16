# Cluster: 1
# AI: GEMINI
# Tesztesetek száma: 27

Feature: OOXML MS Word compatibility in AOO

Background:
Given I have an Apache account to access test documents
And I have MS Word 2007 installed
And I have AOO Writer installed

Scenario Outline: Verify OOXML feature support in AOO
Given I open the document <document> from <url> in MS Word 2007
When I open the same document in AOO
Then the document should open successfully
And the display in AOO should match the display in MS Word 2007

Examples:
| document | url |
| FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_border/ |
| FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_position/ |
| FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_scale/ |
| FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_shading/ |
| FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/character_spacing/ |
| FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_effect/ |
| FFCMS2007FFCSW_CharacterStyle_Font0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_name/ |
| FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_size/ |
| FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_style/ |
| multiple_properties.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/multiple_properties/ |
| FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_background_color/ |
| FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_color/ |
| FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/underline_style/ |
| FFCMS2007FFCSW_Columns_paragraph0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/column/ |
| FFCMS2007FFCSW_Break_PageBreak0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break/ |
| text_direction.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/text_direction/ |
| FFCMS2007FFCSW_CharacterStyle_Font0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/character/font_color/ |