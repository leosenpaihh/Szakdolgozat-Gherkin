# Csoport: 29
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-1772_Cell_Merge.html
# Teszt: AOOTest-1775_Number.html
# Teszt: AOOTest-1774_Font.html
# Teszt: AOOTest-1773_Fill.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-1762_Alignment.html
# Teszt: AOOTest-1770_Border.html

Feature: OOXML Cell Style Support in AOO

  Background:
    Given I have access to the Apache OpenOffice test data repository

  Scenario Outline: Verify cell style compatibility between MS Excel and AOO Calc
    Given I open the document "<filename>" in MS Excel 2007
    When I open the document "<filename>" in AOO
    Then the document should open successfully
    And the display of "<feature>" in AOO should match the display in MS Excel

    Examples:
      | feature         | filename                                      |
      | TextShrinkToFit | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx    |
      | CellMerge       | MS2007FFCSC_CellStyle_CellMerge.xlsx          |
      | Number          | MS2007FFCSC_CellStyle_Number.xlsx             |
      | Font            | MS2007FFCSC_CellStyle_Font.xlsx               |
      | Fill            | MS2007FFCSC_CellStyle_Fill.xlsx               |
      | TextWrapping    | MS2007FFCSC_CellStyle_TextWrapping.xlsx       |
      | TextDirection   | MS2007FFCSC_CellStyle_TextDirection.xlsx      |
      | Alignment       | MS2007FFCSC_CellStyle_Alignment.xlsx          |
      | Border          | MS2007FFCSC_CellStyle_Border.xlsx             |
