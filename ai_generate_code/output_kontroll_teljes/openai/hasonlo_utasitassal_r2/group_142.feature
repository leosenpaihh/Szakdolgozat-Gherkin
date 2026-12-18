# Csoport: 142
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: Check OOXML (MS Word) support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario Outline: Check support for various form features
    When Open the sample document <sample_document> in MS Word 2007
    And Open it in AOO
    Then It can be opened successfully
    And Check the comments for <feature> in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays <expected_display> between MS Word and AOO Writer

    Examples:
      | sample_document                                     | feature                | expected_display                        |
      | FFCMS2007FFCSW_Comments_Macro.docx                 | Form(CheckBoxFormField)| acts same                              |
      | FFCMS2007FFCSW_Comments_Macro.docx                 | Form(DropDownFormField)| acts same                              |
      | FFCMS2007FFCSW_Comments_Macro.docx                 | Form(TextFormField)    | acts same                              |
      | FFCMS2007FFCSW_Comment_forPicture0000.docx        | Comments (picture)      | same                                   |
      | FFCMS2007FFCSW_Comment_forchart0000.docx          | Comments (chart)        | same                                   |
      | FFCMS2007FFCSW_Comments_Macro.docx                 | Comments (macro)        | acts same                              |
