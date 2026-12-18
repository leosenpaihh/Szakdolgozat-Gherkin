# Csoport: 29
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-1770_Border.html

Feature: Check OOXML(MS Excel) support in AOO

  Background:
    Given Need apache.org account to get sample document

  Scenario: Text Shrink To Fit
    Given Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the Cell A1, B1, C1's text in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Cell Merge
    Given Open the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the cell merge attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Number
    Given Open the sample document MS2007FFCSC_CellStyle_Number.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the number attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Font
    Given Open the sample document MS2007FFCSC_CellStyle_Font.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the font attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Fill
    Given Open the sample document MS2007FFCSC_CellStyle_Fill.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the fill attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Text Wrapping
    Given Open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the Cell's text wrapping in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Text Direction
    Given Open the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the text direction attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Alignment
    Given Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Border
    Given Open the sample document MS2007FFCSC_CellStyle_Border.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007
    When Open it in AOO
    Then It can be opened successfully
    And Check the following border attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc
