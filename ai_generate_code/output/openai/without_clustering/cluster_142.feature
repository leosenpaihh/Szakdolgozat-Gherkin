# Cluster: 142
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-2013_Form_CheckBoxFormField.html
Feature: Check OOXML (MS Word) support with feature Form (CheckBoxFormField)

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Open and verify comments in document
    When I open the sample document "FFCMS2007FFCSW_Comments_Macro.docx" from the SVN repository
    And I open it in MS Word 2007
    Then it should open successfully
    When I open it in AOO
    Then it should open successfully
    And I check the comments for macro in both applications
    Then the display and usage should be the same in both MS Word and AOO Writer

# Source: AOOTest-2014_Form_DropDownFormField.html
Feature: Check OOXML (MS Word) support with feature Form (DropDownFormField) in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify support for DropDownFormField in AOO
  When I open the sample document "FFCMS2007FFCSW_Comments_Macro.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/" in MS Word 2007
  Then it should open successfully
  When I open the same document in AOO
  Then it should open successfully
  And I check the comments for macro in step 1 and step 2
  Then the display and usage in step 2 should be the same as the display in step 1

# Source: AOOTest-2015_Form_TextFormField.html
Feature: Check OOXML (MS Word) support with feature Form (TextFormField) in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify functionality of Form (TextFormField) in AOO with MS Word document
  When I open the sample document "FFCMS2007FFCSW_Comments_Macro.docx" from the svn repository
  And I open it in MS Word 2007
  Then it should open successfully
  When I check the comments for macro in step 1 and step 2
  Then the display and usage in step 2 should be the same as the display in step 1

# Source: AOOTest-1897_Comments_picture.html
Feature: Check OOXML (MS Word) Support with Feature Comments (Picture)

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Comments for Picture in AOO
  Given I open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
  When I open it in AOO
  Then it can be opened successfully
  And I check the comments for picture in MS Word and AOO
  Then the display in AOO Writer is the same as the display in MS Word

# Source: AOOTest-1896_Comments_chart.html
Feature: Check OOXML (MS Word) support with feature Comments (chart) in AOO

Background: 
  Given the user has an apache.org account to get the sample document

Scenario: Open and compare comments for chart between MS Word and AOO
  When the user opens the sample document FFCMS2007FFCSW_Comment_forchart0000.docx from svn in MS Word 2007
  Then it can be opened successfully
  When the user opens the same document in AOO
  Then it can be opened successfully
  And the comments for the chart in both MS Word and AOO Writer should display the same

# Source: AOOTest-1902_Comments_macro.html
Feature: Check OOXML (MS Word) support with feature Comments (macro) in AOO

Background: 
  Given I have an apache.org account to get the sample document 

Scenario: Verify Comments (macro) feature support
  Given I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
  When I open it in AOO
  Then it can be opened successfully
  And I check the comments for macro in step 1 and step 2
  Then the display and usage in step 2 should be the same as the display in step 1

