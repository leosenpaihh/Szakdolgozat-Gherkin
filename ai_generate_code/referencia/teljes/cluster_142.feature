# Cluster: 142
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 142

# Source: AOOTest-2013_Form_CheckBoxFormField.html
    Scenario: AOOTest-2013 Form CheckBoxFormField
        Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
        Then It displays and acts same between MS Word and AOO Writer

# Source: AOOTest-2014_Form_DropDownFormField.html
    Scenario: AOOTest-2014 Form DropDownFormField
        Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
        Then It displays and acts same between MS Word and AOO Writer

# Source: AOOTest-2015_Form_TextFormField.html
    Scenario: AOOTest-2015 Form TextFormField
        Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
        Then It displays and acts same between MS Word and AOO Writer

# Source: AOOTest-1897_Comments_picture.html
    Scenario: AOOTest-1897 Comments picture
        Given Open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_forPicture0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for picture in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1896_Comments_chart.html
    Scenario: AOOTest-1896 Comments chart
        Given Open the sample document FFCMS2007FFCSW_Comment_forchart0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comment_forchart0000.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for chart in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1902_Comments_macro.html
    Scenario: AOOTest-1902 Comments macro
        Given Open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached screenshot: FFCMS2007FFCSW_Comments_Macro.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
        Then It displays and acts same between MS Word and AOO Writer
