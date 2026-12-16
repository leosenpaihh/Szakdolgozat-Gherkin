# Cluster: 29
# AI: OPENAI
# Tesztesetek száma: 9

# Source: AOOTest-1791_TextShrinkToFit.html
Feature: Check OOXML (MS Excel) support with feature text shrink to fit in Cell Style

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify text shrink to fit functionality in AOO
    When I open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from svn
    Then it can be opened successfully in AOO
    When I check the text in cells A1, B1, and C1
    Then the display in AOO is the same as in MS Excel 2007

# Source: AOOTest-1772_Cell_Merge.html
Feature: Check OOXML (MS Excel) support with cell merge feature in Cell Style

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Open and check cell merge attributes between MS Excel and AOO Calc
  When I open the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
  Then it can be opened successfully
  When I open it in AOO
  Then it can be opened successfully
  When I check the cell merge attributes between MS Excel and AOO Calc
  Then it displays the same between MS Excel and AOO Calc

# Source: AOOTest-1775_Number.html
Feature: Check OOXML (MS Excel) support with feature number in Cell Style in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify number attributes in Cell Style
  When I open the sample document MS2007FFCSC_CellStyle_Number.xlsx in MS Excel 2007
  Then it can be opened successfully
  When I open it in AOO
  Then it can be opened successfully
  Then I check the number attributes from MS Excel and AOO
  Then the display is the same between MS Excel and AOO Calc

# Source: AOOTest-1774_Font.html
Feature: Check OOXML(MS Excel) support with feature font in Cell Style in AOO

Background:
    Given I have an apache.org account to access the sample document

Scenario: Verify font attributes in AOO and MS Excel
    Given I open the sample document "MS2007FFCSC_CellStyle_Font.xlsx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    Then the document should open successfully in MS Excel
    When I open the same document in AOO
    Then it should open successfully in AOO
    And I check the font attributes in both applications
    Then the display in AOO should be the same as the display in MS Excel

# Source: AOOTest-1773_Fill.html
Feature: Check OOXML support with fill in Cell Style in AOO

Background:
    Given the user has an apache.org account to access the sample document

Scenario: Verify fill attributes in MS Excel and AOO Calc
    When the user opens the sample document "MS2007FFCSC_CellStyle_Fill.xlsx" from svn in MS Excel 2007
    And the user opens the same document in AOO
    Then it can be opened successfully
    And the fill attributes in both applications should display the same

# Source: AOOTest-1792_TextWrapping.html
Feature: Check OOXML(MS Excel) support with feature text wrapping in Cell Style in AOO

Background: 
  Given the user has an apache.org account to get the sample document

Scenario: Validate text wrapping in Cell Style
  When the user opens the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
  Then it can be opened successfully
  When the user opens it in AOO
  Then it can be opened successfully
  When the user checks the Cell's text wrapping in step 1 and step 2
  Then the display in step 2 is the same as the display in step 1

# Source: AOOTest-1776_Text_Direction.html
Feature: OOXML Support for Text Direction in Cell Style

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Check text direction in Cell Style
    When I open the sample document "MS2007FFCSC_CellStyle_TextDirection.xlsx" in MS Excel 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the text direction attributes in both applications should display the same

# Source: AOOTest-1762_Alignment.html
Feature: Check OOXML (MS Excel) Support with Feature Alignment in Cell Style

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify alignment attributes in Cell Style
  When I open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx in MS Excel 2007
  Then it should be opened successfully
  When I open it in AOO
  Then it should be opened successfully
  Then I check the following alignment attributes in step 1 and step 2
  And the display in step 2 should be the same as the display in step 1

# Source: AOOTest-1770_Border.html
Feature: Check OOXML (MS Excel) support with feature border in Cell Style in AOO

Background:
  Given the user has an apache.org account to get the sample document

Scenario: Verify border attributes in AOO and MS Excel
  Given the user opens the sample document MS2007FFCSC_CellStyle_Border.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
  When the user opens the same document in AOO
  Then it can be opened successfully
  And the user checks the following border attributes in step 1 and step 2
  Then the display in step 2 is the same as the display in step 1
  And it displays the same between MS Excel and AOO Calc

