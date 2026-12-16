# Cluster: 1
# AI: OPENAI
# Tesztesetek száma: 27

Feature: OOXML (MS Word) Support in AOO

  Background: 
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Check OOXML(MS Word) support for <feature>
    Given the user opens the sample document "<document>" in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the display of character styles in MS Word is the same as in AOO Writer

    Examples:
      | feature                               | document                                                        |
      | Character border                       | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx        |
      | Character position                     | FFCMS2007FFCSW_CharacterStyle_CharacterPosition0000.docx      |
      | Character scale                        | FFCMS2007FFCSW_CharacterStyle_CharacterScaling0000.docx       |
      | Character shade                        | FFCMS2007FFCSW_CharacterStyle_CharacterShading0000.docx       |
      | Character space                        | FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx       |
      | Font effect                            | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx             |
      | Font name                              | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                    |
      | Font size                              | FFCMS2007FFCSW_CharacterStyle_FontSize0000.docx               |
      | Font style                             | FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx              |
      | Multiple properties                    | FFCMS2007FFCSW_CharacterStyle_FontEffect0000.docx             |
      | Background color in Text               | FFCMS2007FFCSW_CharacterStyle_BackgroundColor0000.docx        |
      | Underline color                        | FFCMS2007FFCSW_CharacterStyle_underlineColor0000.docx        |
      | Underline style                        | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx        |
      | Columns (two and left)                | FFCMS2007FFCSW_Columns_paragraph0000.docx                      |
      | Columns (left)                        | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx        |
      | Text direction                         | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                    |
      | Font color                             | FFCMS2007FFCSW_CharacterStyle_Font0000.docx                    |
      | Page break                             | FFCMS2007FFCSW_Break_PageBreak0000.docx                        |