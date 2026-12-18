# Csoport: 29
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-1770_Border.html

Feature: OOXML MS Excel Cell Style Support in AOO

Scenario: AOOTest-1791 Text Shrink to Fit in Cell Style
Given a sample document MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the Cell A1, B1, C1's text in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1772 Cell Merge in Cell Style
Given a sample document MS2007FFCSC_CellStyle_CellMerge.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the cell merge attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1775 Number in Cell Style
Given a sample document MS2007FFCSC_CellStyle_Number.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the number attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1774 Font in Cell Style
Given a sample document MS2007FFCSC_CellStyle_Font.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the font attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1773 Fill in Cell Style
Given a sample document MS2007FFCSC_CellStyle_Fill.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the fill attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1792 Text Wrapping in Cell Style
Given a sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the Cell's text wrapping in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1776 Text Direction in Cell Style
Given a sample document MS2007FFCSC_CellStyle_TextDirection.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the text direction attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1762 Alignment in Cell Style
Given a sample document MS2007FFCSC_CellStyle_Alignment.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the following alignment attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc

Scenario: AOOTest-1770 Border in Cell Style
Given a sample document MS2007FFCSC_CellStyle_Border.xlsx
When I open the sample document in MS Excel 2007
And I open it in AOO
Then it can be opened successfully
And I check the following border attributes in MS Excel 2007 and AOO
And it displays same between MS Excel and AOO Calc
