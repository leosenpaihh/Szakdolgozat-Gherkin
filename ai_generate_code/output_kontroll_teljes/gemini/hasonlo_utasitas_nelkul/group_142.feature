# Csoport: 142
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: OOXML MS Word Support in AOO

  Background:
    Given I have an Apache account to access the sample documents

  Scenario Outline: Check OOXML support for features in AOO
    Given I open the sample document "<DocumentName>" in MS Word 2007
    When I open the document in AOO
    Then the document should open successfully
    And the display and usage of the feature should be the same between MS Word and AOO Writer

    Examples:
      | DocumentName                     |
      | FFCMS2007FFCSW_Comments_Macro.docx |

  Scenario Outline: Check OOXML support for comments in AOO
    Given I open the sample document "<DocumentName>" in MS Word 2007
    When I open the document in AOO
    Then the document should open successfully
    And the display of the comment should be the same between MS Word and AOO Writer

    Examples:
      | DocumentName                           |
      | FFCMS2007FFCSW_Comment_forPicture0000.docx |
      | FFCMS2007FFCSW_Comment_forchart0000.docx   |
