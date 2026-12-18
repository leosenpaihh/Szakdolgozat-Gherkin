# Csoport: 142
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: OOXML MS Word support for comments and form fields

  Scenario Outline: Verify display and behavior of comments for <feature> in AOO Writer matches MS Word
    Given an apache.org account is available to get the sample document
    When I open the sample document "<document>" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" in MS Word 2007
    And I open the sample document "<document>" in AOO
    Then it can be opened successfully
    And the comments for <feature> display and act the same between MS Word and AOO Writer

    Examples:
      | feature               | document                                     |
      | CheckBoxFormField     | FFCMS2007FFCSW_Comments_Macro.docx           |
      | DropDownFormField     | FFCMS2007FFCSW_Comments_Macro.docx           |
      | TextFormField         | FFCMS2007FFCSW_Comments_Macro.docx           |
      | picture               | FFCMS2007FFCSW_Comment_forPicture0000.docx   |
      | chart                 | FFCMS2007FFCSW_Comment_forchart0000.docx     |
      | macro                 | FFCMS2007FFCSW_Comments_Macro.docx           |
