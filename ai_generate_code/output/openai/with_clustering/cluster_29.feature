# Cluster: 29
# AI: OPENAI
# Tesztesetek száma: 9

Feature: Check OOXML support with various cell styles in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Check OOXML support with feature <feature> in Cell Style, in AOO
    When Open the sample document <document> in MS Excel 2007
    And Open it in AOO 
    Then It can be opened successfully
    And Check the <check_attribute> in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Examples:
    | feature                   | document                                           | check_attribute                  |
    | text shrink to fit       | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx       | Cell A1, B1, C1's text          |
    | cell merge               | MS2007FFCSC_CellStyle_CellMerge.xlsx              | cell merge attributes            |
    | number                   | MS2007FFCSC_CellStyle_Number.xlsx                  | number attributes                |
    | font                     | MS2007FFCSC_CellStyle_Font.xlsx                    | font attributes                  |
    | fill                     | MS2007FFCSC_CellStyle_Fill.xlsx                    | fill attributes                  |
    | text wrapping            | MS2007FFCSC_CellStyle_TextWrapping.xlsx            | Cell's text wrapping             |
    | text direction           | MS2007FFCSC_CellStyle_TextDirection.xlsx           | text direction attributes        |
    | alignment                | MS2007FFCSC_CellStyle_Alignment.xlsx               | alignment attributes             |
    | border                   | MS2007FFCSC_CellStyle_Border.xlsx                  | border attributes                |