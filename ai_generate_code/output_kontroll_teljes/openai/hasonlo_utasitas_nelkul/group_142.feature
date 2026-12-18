# Csoport: 142
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2013_Form_CheckBoxFormField.html
# Teszt: AOOTest-2014_Form_DropDownFormField.html
# Teszt: AOOTest-2015_Form_TextFormField.html
# Teszt: AOOTest-1897_Comments_picture.html
# Teszt: AOOTest-1896_Comments_chart.html
# Teszt: AOOTest-1902_Comments_macro.html

Feature: Check OOXML (MS Word) support in AOO

  Background: 
    Given I need an apache.org account to get the sample document

  Scenario: Check OOXML support with feature Form (CheckBoxFormField)
    When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for macro in step 1 and step 2 to see display and usage in step 2 is the same with display in step 1
    Then it displays and acts the same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Form (DropDownFormField)
    When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for macro in step 1 and step 2 to see display and usage in step 2 is the same with display in step 1
    Then it displays and acts the same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Form (TextFormField)
    When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for macro in step 1 and step 2 to see display and usage in step 2 is the same with display in step 1
    Then it displays and acts the same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Comments (picture)
    When I open the sample document FFCMS2007FFCSW_Comment_forPicture0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for picture in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Comments (chart)
    When I open the sample document FFCMS2007FFCSW_Comment_forchart0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for chart in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML support with feature Comments (macro)
    When I open the sample document FFCMS2007FFCSW_Comments_Macro.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the comments for macro in step 1 and step 2 to see display and usage in step 2 is the same with display in step 1
    Then it displays and acts the same between MS Word and AOO Writer
