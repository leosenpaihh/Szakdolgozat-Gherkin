# Csoport: 142
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: OOXML MS Word compatibility in Apache OpenOffice

Background:
Given I have an Apache account
And I have access to the SVN repository at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/

Scenario Outline: Verify OOXML feature support in AOO
Given I have the sample document <document> from MS Word 2007
When I open the document in AOO
Then the document should open successfully
And the <feature> should display and act the same as in MS Word

Examples:
| document | feature |
| FFCMS2007FFCSW_Comments_Macro.docx | CheckBoxFormField |
| FFCMS2007FFCSW_Comments_Macro.docx | DropDownFormField |
| FFCMS2007FFCSW_Comments_Macro.docx | TextFormField |
| FFCMS2007FFCSW_Comment_forPicture0000.docx | Comments (picture) |
| FFCMS2007FFCSW_Comment_forchart0000.docx | Comments (chart) |
| FFCMS2007FFCSW_Comments_Macro.docx | Comments (macro) |
