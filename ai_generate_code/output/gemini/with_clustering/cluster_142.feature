# Cluster: 142
# AI: GEMINI
# Tesztesetek száma: 6

Feature: OOXML MS Word compatibility in Apache OpenOffice

  Background:
    Given I have an apache.org account
    And I have access to the sample document from SVN

  Scenario Outline: Check OOXML MS Word feature support in AOO
    Given the document "<document>" is opened in MS Word 2007
    When I open the document in AOO
    Then it should open successfully
    And the "<feature>" should display and act the same as in MS Word

    Examples:
      | document                                 | feature             |
      | FFCMS2007FFCSW_Comments_Macro.docx       | CheckBoxFormField   |
      | FFCMS2007FFCSW_Comments_Macro.docx       | DropDownFormField   |
      | FFCMS2007FFCSW_Comments_Macro.docx       | TextFormField       |
      | FFCMS2007FFCSW_Comment_forPicture0000.docx | Comments (picture)  |
      | FFCMS2007FFCSW_Comment_forchart0000.docx  | Comments (chart)    |
      | FFCMS2007FFCSW_Comments_Macro.docx       | Comments (macro)    |