# Csoport: 29
# Feltetel: hasonlo_utasitassal_r2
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

Feature: OOXML Cell Style compatibility in AOO

  Background:
    Given I have an Apache OpenOffice environment
    And I have an apache.org account to access the SVN repository

  Scenario Outline: Verify OOXML Cell Style support for <feature>
    Given I open the document "<filename>" in MS Excel 2007
    When I open the same document in AOO
    Then the document should open successfully
    And the <attribute> display in AOO should be the same as in MS Excel 2007

    Examples:
      | feature         | filename                                | attribute                     |
      | Text Shrink     | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx | Cell A1, B1, and C1 text      |
      | Cell Merge      | MS2007FFCSC_CellStyle_CellMerge.xlsx       | cell merge attributes         |
      | Number          | MS2007FFCSC_CellStyle_Number.xlsx          | number attributes             |
      | Font            | MS2007FFCSC_CellStyle_Font.xlsx            | font attributes               |
      | Fill            | MS2007FFCSC_CellStyle_Fill.xlsx            | fill attributes               |
      | Text Wrapping   | MS2007FFCSC_CellStyle_TextWrapping.xlsx    | text wrapping                 |
      | Text Direction  | MS2007FFCSC_CellStyle_TextDirection.xlsx   | text direction attributes     |
      | Alignment       | MS2007FFCSC_CellStyle_Alignment.xlsx       | alignment attributes          |
      | Border          | MS2007FFCSC_CellStyle_Border.xlsx          | border attributes             |
