# Csoport: 29
# Feltetel: hasonlo_utasitassal_r2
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

Feature: Check OOXML (MS Excel) support with Cell Style features in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Verify Cell Style feature support in AOO
    When Open the sample document <document> in MS Excel 2007
    And Open it in AOO
    Then It can be opened successfully
    And Check the <feature> attributes in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

    Examples: 
      | document                                            | feature                   |
      | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx        | text shrink to fit       |
      | MS2007FFCSC_CellStyle_CellMerge.xlsx               | cell merge               |
      | MS2007FFCSC_CellStyle_Number.xlsx                  | number                   |
      | MS2007FFCSC_CellStyle_Font.xlsx                    | font                     |
      | MS2007FFCSC_CellStyle_Fill.xlsx                    | fill                     |
      | MS2007FFCSC_CellStyle_TextWrapping.xlsx            | text wrapping            |
      | MS2007FFCSC_CellStyle_TextDirection.xlsx           | text direction           |
      | MS2007FFCSC_CellStyle_Alignment.xlsx               | alignment                |
      | MS2007FFCSC_CellStyle_Border.xlsx                  | border                   |
