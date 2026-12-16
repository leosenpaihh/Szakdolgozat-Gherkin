# Cluster: 29
# AI: GEMINI
# Tesztesetek száma: 9

Feature: OOXML Cell Style Support in AOO

  Background:
    Given I have an Apache OpenOffice account to access the test data repository

  Scenario Outline: Verify cell style feature compatibility between MS Excel and AOO
    Given I open the sample document "<filename>" in MS Excel 2007
    When I open the document "<filename>" in AOO
    Then the document should open successfully
    And the display of "<feature>" in AOO should match the display in MS Excel 2007

    Examples:
      | feature         | filename                                      |
      | Text Shrink     | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx    |
      | Cell Merge      | MS2007FFCSC_CellStyle_CellMerge.xlsx          |
      | Number          | MS2007FFCSC_CellStyle_Number.xlsx             |
      | Font            | MS2007FFCSC_CellStyle_Font.xlsx               |
      | Fill            | MS2007FFCSC_CellStyle_Fill.xlsx               |
      | Text Wrapping   | MS2007FFCSC_CellStyle_TextWrapping.xlsx       |
      | Text Direction  | MS2007FFCSC_CellStyle_TextDirection.xlsx      |
      | Alignment       | MS2007FFCSC_CellStyle_Alignment.xlsx          |
      | Border          | MS2007FFCSC_CellStyle_Border.xlsx             |