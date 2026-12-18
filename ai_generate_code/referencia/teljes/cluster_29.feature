# Cluster: 29
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 9

Feature: Cluster 29

# Source: AOOTest-1791_TextShrinkToFit.html
    Scenario: AOOTest-1791 TextShrinkToFit
        Given Open the sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_TextShrinkToFit.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the Cell A1, B1, C1's text in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1772_Cell_Merge.html
    Scenario: AOOTest-1772 Cell Merge
        Given Open the sample document MS2007FFCSC_CellStyle_CellMerge.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_CellMerge.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the cell merge attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1775_Number.html
    Scenario: AOOTest-1775 Number
        Given Open the sample document MS2007FFCSC_CellStyle_Number.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Number.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the number attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1774_Font.html
    Scenario: AOOTest-1774 Font
        Given Open the sample document MS2007FFCSC_CellStyle_Font.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Font.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the font attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1773_Fill.html
    Scenario: AOOTest-1773 Fill
        Given Open the sample document MS2007FFCSC_CellStyle_Fill.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Fill.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the fill attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1792_TextWrapping.html
    Scenario: AOOTest-1792 TextWrapping
        Given Open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_TextWrapping.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the Cell's text wrapping in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1776_Text_Direction.html
    Scenario: AOOTest-1776 Text Direction
        Given Open the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_TextDirection.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the text direction attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1762_Alignment.html
    Scenario: AOOTest-1762 Alignment
        Given Open the sample document MS2007FFCSC_CellStyle_Alignment.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Alignment.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following alignment attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc

# Source: AOOTest-1770_Border.html
    Scenario: AOOTest-1770 Border
        Given Open the sample document MS2007FFCSC_CellStyle_Border.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/) in MS Excel 2007 (see attached screenshot: MS2007FFCSC_CellStyle_Border.jpg)
        When Open it in AOO
        Then It can be opened successfully
        When Check the following border attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
        Then It displays same between MS Excel and AOO Calc
