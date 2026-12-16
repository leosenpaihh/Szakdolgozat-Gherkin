# Cluster: 29
# AI: DEEPSEEK
# Tesztesetek száma: 9

# Source: AOOTest-1791_TextShrinkToFit.html
Feature: Text Shrink to Fit Cell Style OOXML Support

Scenario: Verify text shrink to fit in Cell Style from MS Excel file
  Given an apache.org account to get the sample document
  When I open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/ in MS Excel 2007
  And I open it in AOO
  Then it can be opened successfully
  When I check the text in Cell A1, B1, C1 from the display in MS Excel 2007 and the display in AOO Calc
  Then it displays same between MS Excel and AOO Calc

# Source: AOOTest-1772_Cell_Merge.html
Feature: Check OOXML (MS Excel) support for cell merge in Cell Style in AOO

Scenario: Verify cell merge display matches between MS Excel 2007 and AOO Calc
  Given apache.org account is available to get sample document
  When Open the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_CellMerge.jpg)
  Then Open it in AOO
  And It can be opened successfully
  When Check the cell merge attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1775_Number.html
Feature: OOXML (MS Excel) support for number feature in Cell Style in AOO

Scenario: Check OOXML (MS Excel) support with number feature in Cell Style in AOO
  Given I have an apache.org account to get the sample document
  When I open the sample document MS2007FFCSC_CellStyle_Number.xlsx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Number.jpg)
  And I open it in AOO
  Then it can be opened successfully
  When I check the number attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then it displays same between MS Excel and AOO Calc

# Source: AOOTest-1774_Font.html
Feature: Check OOXML (MS Excel) support with font feature in Cell Style in AOO

  Scenario: Verify font in Cell Style is displayed the same in AOO Calc as in MS Excel 2007
    Given an apache.org account is available to get the sample document
    When I open the sample document MS2007FFCSC_CellStyle_Font.xlsx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    And I open the same sample document in AOO
    Then the document can be opened successfully in AOO
    And the font attributes display in AOO Calc is the same as the display in MS Excel 2007

# Source: AOOTest-1773_Fill.html
Feature: Check OOXML (MS Excel) support with feature fill in Cell Style in AOO

  Scenario: Verify fill attributes in Cell Style between MS Excel 2007 and AOO Calc
    Given a user has an apache.org account to get the sample document
    When the sample document MS2007FFCSC_CellStyle_Fill.xlsx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    And the same document is opened in AOO
    Then it can be opened successfully in AOO
    And the fill attributes in both MS Excel and AOO Calc are checked
    And it displays the same between MS Excel and AOO Calc

# Source: AOOTest-1792_TextWrapping.html
Feature: Check OOXML (MS Excel) support for text wrapping in Cell Style in AOO

  Scenario: Verify text wrapping in Cell Style is displayed consistently between MS Excel and AOO Calc
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    And the same document is opened in AOO
    Then the document can be opened successfully in AOO
    And the cell's text wrapping display in AOO is the same as the display in MS Excel

# Source: AOOTest-1776_Text_Direction.html
Feature: Check OOXML (MS Excel) support for text direction in Cell Style

Scenario: Verify text direction in Cell Style is displayed consistently between MS Excel 2007 and AOO
Given an apache.org account is available to get the sample document
When the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
And the same document is opened in AOO
Then the document can be opened successfully in AOO
And the text direction attributes in MS Excel 2007 and AOO are checked
And it displays the same between MS Excel and AOO Calc

# Source: AOOTest-1762_Alignment.html
Feature: Check OOXML (MS Excel) support for Alignment in Cell Style in AOO

  Scenario: Verify Alignment attributes in Cell Style are preserved when opening an MS Excel 2007 document in AOO
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSC_CellStyle_Alignment.xlsx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    And the same document is opened in AOO
    Then it can be opened successfully in AOO
    And the alignment attributes checked in MS Excel 2007 display the same between MS Excel and AOO Calc

# Source: AOOTest-1770_Border.html
Feature: Check OOXML MS Excel support for border feature in Cell Style in AOO

  Scenario: Verify border attributes in Cell Style are displayed the same in MS Excel 2007 and AOO Calc
    Given need apache.org account to get sample document
    When Open the sample document MS2007FFCSC_CellStyle_Border.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Border.jpg)
    And Open it in AOO
    Then It can be opened successfully
    And Check the following border attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    And It displays same between MS Excel and AOO Calc

