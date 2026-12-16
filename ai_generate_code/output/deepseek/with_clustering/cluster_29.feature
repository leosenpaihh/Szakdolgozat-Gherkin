# Cluster: 29
# AI: DEEPSEEK
# Tesztesetek száma: 9

Feature: OOXML Cell Style Support in AOO

  Background:
    Given an apache.org account is available to get sample documents

  Scenario Outline: Check OOXML cell style feature <feature> support
    Given the sample document <document> is opened in MS Excel 2007
    When the sample document <document> is opened in AOO
    Then it can be opened successfully
    And the <attribute> in step 1 and step 2 are checked
    And it displays same between MS Excel and AOO Calc

    Examples:
      | feature              | document                                              | attribute                  |
      | text shrink to fit   | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx            | Cell A1, B1, C1's text     |
      | cell merge           | MS2007FFCSC_CellStyle_CellMerge.xlsx                  | cell merge attributes      |
      | number               | MS2007FFCSC_CellStyle_Number.xlsx                     | number attributes          |
      | font                 | MS2007FFCSC_CellStyle_Font.xlsx                       | font attributes            |
      | fill                 | MS2007FFCSC_CellStyle_Fill.xlsx                       | fill attributes            |
      | text wrapping        | MS2007FFCSC_CellStyle_TextWrapping.xlsx               | Cell's text wrapping       |
      | text direction       | MS2007FFCSC_CellStyle_TextDirection.xlsx              | text direction attributes  |
      | alignment            | MS2007FFCSC_CellStyle_Alignment.xlsx                  | alignment attributes       |
      | border               | MS2007FFCSC_CellStyle_Border.xlsx                     | border attributes          |