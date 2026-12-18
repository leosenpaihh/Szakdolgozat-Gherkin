# Csoport: 142
# Feltetel: hasonlo_utasitassal_r3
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

  Scenario Outline: Check OOXML support with feature <Feature>
    When Open the sample document "<SampleDocument>" from svn("<DocumentLink>") in MS Word 2007
    And Open it in AOO
    Then It can be opened successfully
    And Check the comments for <CommentType> in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays <DisplayResult>

    Examples:
      | Feature            | SampleDocument                                | DocumentLink                                                                          | CommentType      | DisplayResult                                                        |
      | Form(CheckBoxFormField)  | FFCMS2007FFCSW_Comments_Macro.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | macro            | and acts same between MS Word and AOO Writer                       |
      | Form(DropDownFormField) | FFCMS2007FFCSW_Comments_Macro.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | macro            | and acts same between MS Word and AOO Writer                       |
      | Form(TextFormField)     | FFCMS2007FFCSW_Comments_Macro.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | macro            | and acts same between MS Word and AOO Writer                       |
      | Comments (picture)      | FFCMS2007FFCSW_Comment_forPicture0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | picture          | same between MS Word and AOO Writer                                  |
      | Comments (chart)        | FFCMS2007FFCSW_Comment_forchart0000.docx | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | chart            | same between MS Word and AOO Writer                                  |
      | Comments (macro)        | FFCMS2007FFCSW_Comments_Macro.docx  | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ | macro            | and acts same between MS Word and AOO Writer                       |
