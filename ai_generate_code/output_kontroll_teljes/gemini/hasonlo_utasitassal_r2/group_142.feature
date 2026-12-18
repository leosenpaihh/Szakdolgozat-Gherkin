# Csoport: 142
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: OOXML MS Word compatibility in Apache OpenOffice

Background:
Given I have an active apache.org account
And I have access to the SVN repository

Scenario Outline: Verify MS Word feature support in AOO
Given the sample document <document_name> is opened in MS Word 2007
When I open the document in AOO
Then it opens successfully
And the <feature> displays and acts the same as in MS Word 2007

Examples:
| document_name                     | feature                                   |
| FFCMS2007FFCSW_Comments_Macro.docx | CheckBoxFormField                          |
| FFCMS2007FFCSW_Comments_Macro.docx | DropDownFormField                          |
| FFCMS2007FFCSW_Comments_Macro.docx | TextFormField                              |
| FFCMS2007FFCSW_Comment_forPicture0000.docx | Comments (picture)                         |
| FFCMS2007FFCSW_Comment_forchart0000.docx | Comments (chart)                           |
| FFCMS2007FFCSW_Comments_Macro.docx | Comments (macro)                           |
