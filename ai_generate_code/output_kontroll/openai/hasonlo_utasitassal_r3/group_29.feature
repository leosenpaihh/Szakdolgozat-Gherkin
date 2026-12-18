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

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with various cell style features in AOO
    When I open the sample document "<document>" in MS Excel 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the "<feature>" attributes in both steps to see if the display is the same
    Then it displays the same between MS Excel and AOO Calc

  Examples:
    | document                                           | feature                       |
    | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx       | text shrink to fit           |
    | MS2007FFCSC_CellStyle_CellMerge.xlsx              | cell merge                   |
    | MS2007FFCSC_CellStyle_Number.xlsx                 | number                       |
    | MS2007FFCSC_CellStyle_Font.xlsx                   | font                         |
    | MS2007FFCSC_CellStyle_Fill.xlsx                   | fill                         |
    | MS2007FFCSC_CellStyle_TextWrapping.xlsx           | text wrapping                |
    | MS2007FFCSC_CellStyle_TextDirection.xlsx          | text direction               |
    | MS2007FFCSC_CellStyle_Alignment.xlsx              | alignment                    |
    | MS2007FFCSC_CellStyle_Border.xlsx                 | border                       |
