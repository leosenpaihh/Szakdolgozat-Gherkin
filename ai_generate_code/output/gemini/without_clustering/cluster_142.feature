# Cluster: 142
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-2013_Form_CheckBoxFormField.html
Feature: Check OOXML(MS Word) support with feature Form(CheckBoxFormField) in AOO

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSW_Comments_Macro.docx from the SVN repository

  Scenario: Verify CheckBoxFormField support between MS Word 2007 and AOO Writer
    Given I open the sample document FFCMS2007FFCSW_Comments_Macro.docx in MS Word 2007
    When I open the same document in AOO Writer
    Then the document should open successfully in AOO
    And the display and usage of the comments for macro should be the same in AOO Writer as in MS Word 2007

# Source: AOOTest-2014_Form_DropDownFormField.html
Feature: Check OOXML MS Word support with feature Form DropDownFormField in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Validate DropDownFormField compatibility between MS Word and AOO Writer
    Given I have the sample document FFCMS2007FFCSW_Comments_Macro.docx from the SVN repository
    When I open the document in MS Word 2007
    And I open the document in AOO
    Then the document should open successfully in AOO
    And the comments for the macro should display and act the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-2015_Form_TextFormField.html
Feature: Check OOXML(MS Word) support with feature Form(TextFormField) in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify TextFormField form features in OOXML documents
    Given I have opened the sample document FFCMS2007FFCSW_Comments_Macro.docx in MS Word 2007
    When I open the document in AOO
    Then the document should be opened successfully
    And the comments for the macro should display and act the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1897_Comments_picture.html
Feature: OOXML MS Word support for comments on pictures

Background:
Given I have an apache.org account to access sample documents

Scenario: Verify comments on pictures in OOXML files
Given I open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx in MS Word 2007
When I open the document in AOO
Then the document is opened successfully
And the comments for the picture display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1896_Comments_chart.html
Feature: OOXML MS Word support for comments in charts

  Background:
    Given I have an Apache OpenOffice account to access the test data repository

  Scenario: Check OOXML MS Word support for comments in charts
    Given the sample document FFCMS2007FFCSW_Comment_forchart0000.docx is opened in MS Word 2007
    When I open the same document in AOO
    Then the document should open successfully
    And the comments for the chart should display the same in AOO Writer as they do in MS Word 2007

# Source: AOOTest-1902_Comments_macro.html
Feature: OOXML MS Word support for comments with macros

  Background:
    Given I have an Apache account to access the sample document

  Scenario: Check OOXML MS Word support with feature Comments (macro) in AOO
    Given the sample document FFCMS2007FFCSW_Comments_Macro.docx is opened in MS Word 2007
    When I open the document in AOO
    Then the document should be opened successfully
    And the display and usage of comments for macros in AOO should be the same as in MS Word 2007

