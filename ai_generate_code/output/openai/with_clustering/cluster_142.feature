# Cluster: 142
# AI: OPENAI
# Tesztesetek száma: 6

Feature: Check OOXML (MS Word) support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support for different features in AOO
    When I open the sample document "<document>" in MS Word 2007
    Then it can be opened successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the comments for "<feature>" in step 1 and step 2
    Then it displays "<expected_result>" between MS Word and AOO Writer

    Examples:
      | document                                           | feature           | expected_result                           |
      | FFCMS2007FFCSW_Comments_Macro.docx               | Form(CheckBoxFormField)    | acts same                               |
      | FFCMS2007FFCSW_Comments_Macro.docx               | Form(DropDownFormField)    | acts same                               |
      | FFCMS2007FFCSW_Comments_Macro.docx               | Form(TextFormField)         | acts same                               |
      | FFCMS2007FFCSW_Comment_forPicture0000.docx      | Comments (picture)           | same                                    |
      | FFCMS2007FFCSW_Comment_forchart0000.docx        | Comments (chart)             | same                                    |
      | FFCMS2007FFCSW_Comments_Macro.docx               | Comments (macro)             | acts same                               |