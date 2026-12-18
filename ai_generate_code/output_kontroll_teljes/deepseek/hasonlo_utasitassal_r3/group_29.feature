# Csoport: 29
# Feltetel: hasonlo_utasitassal_r3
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

Feature: OOXML MS Excel cell style support in AOO

  Scenario Outline: Verify <feature> cell style displays consistently between MS Excel and AOO Calc
    Given I have access to the apache.org account to obtain the sample document
    And I open the sample document <document> in MS Excel 2007
    When I open the sample document <document> in AOO
    Then it can be opened successfully
    And I check the <feature> attributes in step 1 and step 2
    And the display in step 2 is the same as the display in step 1
    And it displays the same between MS Excel and AOO Calc

    Examples:
      | feature           | document                                                     |
      | text shrink to fit| MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx                   |
      | cell merge        | MS2007FFCSC_CellStyle_CellMerge.xlsx                         |
      | number            | MS2007FFCSC_CellStyle_Number.xlsx                            |
      | font              | MS2007FFCSC_CellStyle_Font.xlsx                              |
      | fill              | MS2007FFCSC_CellStyle_Fill.xlsx                              |
      | text wrapping     | MS2007FFCSC_CellStyle_TextWrapping.xlsx                      |
      | text direction    | MS2007FFCSC_CellStyle_TextDirection.xlsx                     |
      | alignment         | MS2007FFCSC_CellStyle_Alignment.xlsx                         |
      | border            | MS2007FFCSC_CellStyle_Border.xlsx                            |
