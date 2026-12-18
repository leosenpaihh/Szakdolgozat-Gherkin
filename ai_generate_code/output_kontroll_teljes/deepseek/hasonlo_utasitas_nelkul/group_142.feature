# Csoport: 142
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: Check OOXML (MS Word) support in AOO

Scenario: AOOTest-2013 - Check OOXML support with feature Form (CheckBoxFormField) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for macro in step 1 and step 2 are checked to see display and usage in step 2 is the same with display in step 1
And it displays and acts same between MS Word and AOO Writer

Scenario: AOOTest-2014 - Check OOXML support with feature Form (DropDownFormField) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for macro in step 1 and step 2 are checked to see display and usage in step 2 is the same with display in step 1
And it displays and acts same between MS Word and AOO Writer

Scenario: AOOTest-2015 - Check OOXML support with feature Form (TextFormField) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for macro in step 1 and step 2 are checked to see display and usage in step 2 is the same with display in step 1
And it displays and acts same between MS Word and AOO Writer

Scenario: AOOTest-1897 - Check OOXML support with feature Comments (picture) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_forPicture0000.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for picture in step 1 and step 2 are checked to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1896 - Check OOXML support with feature Comments (chart) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comment_forchart0000.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_forchart0000.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for chart in step 1 and step 2 are checked to see display in step 2 is the same with display in step 1
And it displays same between MS Word and AOO Writer

Scenario: AOOTest-1902 - Check OOXML support with feature Comments (macro) in AOO
Given an apache.org account is needed to get the sample document
When the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
And it is opened in AOO
Then it can be opened successfully
And the comments for macro in step 1 and step 2 are checked to see display and usage in step 2 is the same with display in step 1
And it displays and acts same between MS Word and AOO Writer
