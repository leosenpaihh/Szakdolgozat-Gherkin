# Cluster: 142
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-2013_Form_CheckBoxFormField.html
Feature: Check OOXML(MS Word) support with feature Form(CheckBoxFormField) in AOO
  Scenario: Verify CheckBoxFormField support in OOXML MS Word document
    Given an apache.org account is required to get the sample document
    When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    Then I open it in AOO
    And it can be opened successfully
    And I check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
    Then it displays and acts same between MS Word and AOO Writer

# Source: AOOTest-2014_Form_DropDownFormField.html
Feature: Check OOXML(MS Word) support with feature Form(DropDownFormField), in AOO

Scenario: Verify comments for macro display and usage in AOO Writer matches MS Word
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/ in MS Word 2007
And I open it in AOO
Then it can be opened successfully
When I check the comments for macro in step 1 and step 2
Then it displays and acts same between MS Word and AOO Writer

# Source: AOOTest-2015_Form_TextFormField.html
Feature: Check OOXML(MS Word) support with feature Form(TextFormField), in AOO

Scenario: Verify Form(TextFormField) support in OOXML MS Word document
Given an apache.org account is available to get the sample document
When open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
And open it in AOO
Then it can be opened successfully
When check the comments for macro in step 1 and step 2, to see display and usage in step 2 is the same with display in step 1
Then it displays and acts same between MS Word and AOO Writer

# Source: AOOTest-1897_Comments_picture.html
Feature: Check OOXML(MS Word) support with feature Comments (picture), in AOO

  Scenario: Verify comments for picture in OOXML MS Word document
    Given an apache.org account is available to get the sample document
    When Open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And Open it in AOO
    Then It can be opened successfully
    When Check the comments for picture in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

# Source: AOOTest-1896_Comments_chart.html
Feature: Comments chart OOXML support

Scenario: Check OOXML comments support for chart in MS Word and AOO Writer
  Given a sample document FFCMS2007FFCSW_Comment_forchart0000.docx is available from svn
  When the sample document is opened in MS Word 2007
  And the sample document is opened in AOO Writer
  Then the document opens successfully in AOO Writer
  And the comments for chart display in AOO Writer is the same as in MS Word 2007

# Source: AOOTest-1902_Comments_macro.html
Feature: Check OOXML(MS Word) support with feature Comments (macro), in AOO
  The test requires an apache.org account to get the sample document.

  Scenario: Open the sample document with macro comments in AOO and compare with MS Word 2007
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is available from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/)
    When the sample document is opened in MS Word 2007
    And the sample document is opened in AOO
    Then it can be opened successfully in AOO
    And the comments for macro in MS Word 2007 and AOO are checked
    And it displays and acts same between MS Word and AOO Writer

