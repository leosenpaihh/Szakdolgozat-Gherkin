# Csoport: 142
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: OOXML MS Word support in AOO

  Background:
    Given an apache.org account is available to get the sample document

  Scenario Outline: Check OOXML MS Word support with form field features
    Given the sample document "<document>" is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the comments for "<feature>" in MS Word and AOO Writer display and act the same

    Examples:
      | document                                    | feature           |
      | FFCMS2007FFCSW_Comments_Macro.docx          | CheckBoxFormField |
      | FFCMS2007FFCSW_Comments_Macro.docx          | DropDownFormField |
      | FFCMS2007FFCSW_Comments_Macro.docx          | TextFormField     |

  Scenario Outline: Check OOXML MS Word support with comments features
    Given the sample document "<document>" is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the comments for "<feature>" in MS Word and AOO Writer display the same

    Examples:
      | document                                       | feature |
      | FFCMS2007FFCSW_Comment_forPicture0000.docx     | picture |
      | FFCMS2007FFCSW_Comment_forchart0000.docx       | chart   |
      | FFCMS2007FFCSW_Comments_Macro.docx             | macro   |
