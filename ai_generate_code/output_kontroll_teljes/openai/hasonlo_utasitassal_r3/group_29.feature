# Csoport: 29
# Feltetel: hasonlo_utasitassal_r3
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
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check feature support in Cell Style
    When I open the sample document "<document>" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the "<attribute>" in step 1 and step 2 to see if the display in step 2 is the same as the display in step 1
    Then it displays the same between MS Excel and AOO Calc

  Examples:
    | document                                           | attribute                 |
    | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx       | text                      |
    | MS2007FFCSC_CellStyle_CellMerge.xlsx              | cell merge attributes     |
    | MS2007FFCSC_CellStyle_Number.xlsx                 | number attributes         |
    | MS2007FFCSC_CellStyle_Font.xlsx                   | font attributes           |
    | MS2007FFCSC_CellStyle_Fill.xlsx                   | fill attributes           |
    | MS2007FFCSC_CellStyle_TextWrapping.xlsx           | text wrapping             |
    | MS2007FFCSC_CellStyle_TextDirection.xlsx          | text direction attributes  |
    | MS2007FFCSC_CellStyle_Alignment.xlsx              | alignment attributes      |
    | MS2007FFCSC_CellStyle_Border.xlsx                 | border attributes         |
