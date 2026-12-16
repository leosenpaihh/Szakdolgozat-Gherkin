# Cluster: 29
# AI: GEMINI
# Tesztesetek száma: 9

# Source: AOOTest-1791_TextShrinkToFit.html
Feature: OOXML MS Excel text shrink to fit support in AOO

  Scenario: Check text shrink to fit feature compatibility between MS Excel and AOO
    Given I have access to the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from the Apache OpenOffice test repository
    When I open the document in MS Excel 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the text display in cells A1, B1, and C1 in AOO should match the display in MS Excel 2007

# Source: AOOTest-1772_Cell_Merge.html
Feature: Cell Merge support in AOO for OOXML documents

  Scenario: Check OOXML cell merge support in AOO
    Given I have access to the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from the Apache SVN repository
    When I open the document in MS Excel 2007
    And I open the same document in AOO
    Then the cell merge attributes should be displayed correctly in AOO
    And the display in AOO Calc should match the display in MS Excel 2007

# Source: AOOTest-1775_Number.html
Feature: OOXML MS Excel support for number Cell Style in AOO

  Scenario: Check number attributes consistency between MS Excel 2007 and AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document MS2007FFCSC_CellStyle_Number.xlsx in MS Excel 2007
    And I open the same document in AOO
    Then the document should be opened successfully in AOO
    And the display of number attributes in AOO should be the same as in MS Excel 2007

# Source: AOOTest-1774_Font.html
Feature: OOXML MS Excel font support in Cell Style

Scenario: Check font attributes consistency between MS Excel and AOO Calc
Given I have an apache.org account
And I download the sample document MS2007FFCSC_CellStyle_Font.xlsx from the SVN repository
When I open the document in MS Excel 2007
And I open the document in AOO Calc
Then the document opens successfully
And the font attributes displayed in AOO Calc match the display in MS Excel 2007

# Source: AOOTest-1773_Fill.html
Feature: OOXML MS Excel cell style fill support in AOO

  Scenario: Verify fill attributes in OOXML document
    Given I have an apache.org account
    And I have access to the sample document MS2007FFCSC_CellStyle_Fill.xlsx from the SVN repository
    When I open the sample document in MS Excel 2007
    And I open the same document in AOO Calc
    Then the document should open successfully in AOO
    And the display of fill attributes in AOO should be the same as in MS Excel 2007

# Source: AOOTest-1792_TextWrapping.html
Feature: Text wrapping support in AOO for OOXML documents

  Scenario: Check OOXML text wrapping in Cell Style
    Given I have access to the Apache SVN repository
    When I open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx in MS Excel 2007
    And I open the same document in AOO
    Then AOO should open the document successfully
    And the text wrapping in the cells should display the same in AOO as in MS Excel 2007

# Source: AOOTest-1776_Text_Direction.html
Feature: Check OOXML(MS Excel) support with feature text direction in Cell Style in AOO

Scenario: Verify text direction in Cell Style between MS Excel and AOO
Given the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx is retrieved from the SVN repository
When I open the sample document in MS Excel 2007
And I open the same document in AOO Calc
Then the text direction attributes displayed in AOO Calc should be identical to those displayed in MS Excel 2007

# Source: AOOTest-1762_Alignment.html
Feature: OOXML MS Excel Alignment support in AOO

  Scenario: Verify Alignment attributes for OOXML cell styles in AOO
    Given I have access to the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from the Apache SVN repository
    When I open the document in MS Excel 2007
    And I open the same document in AOO
    Then the alignment attributes should display the same in AOO Calc as they do in MS Excel

# Source: AOOTest-1770_Border.html
Feature: AOOTest-1770_Border

  Scenario: Check OOXML(MS Excel) support with feature border in Cell Style in AOO
    Given I have an apache.org account
    And I have downloaded the sample document MS2007FFCSC_CellStyle_Border.xlsx from the svn repository
    When I open the sample document in MS Excel 2007
    And I open the sample document in AOO Calc
    Then the border attributes displayed in AOO Calc should be the same as the display in MS Excel 2007

