# Cluster: 142
# AI: DEEPSEEK
# Tesztesetek száma: 6

Feature: OOXML MS Word support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Check OOXML MS Word support with comments for <feature> in AOO
    Given the sample document <document> is opened in MS Word 2007
    When the sample document <document> is opened in AOO
    Then it can be opened successfully
    And the comments for <feature> in AOO display and act the same as in MS Word

    Examples:
      | feature              | document                                           |
      | Form(CheckBoxFormField) | FFCMS2007FFCSW_Comments_Macro.docx              |
      | Form(DropDownFormField) | FFCMS2007FFCSW_Comments_Macro.docx              |
      | Form(TextFormField)     | FFCMS2007FFCSW_Comments_Macro.docx              |
      | Comments (picture)      | FFCMS2007FFCSW_Comment_forPicture0000.docx      |
      | Comments (chart)        | FFCMS2007FFCSW_Comment_forchart0000.docx        |
      | Comments (macro)        | FFCMS2007FFCSW_Comments_Macro.docx              |