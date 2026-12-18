# Cluster: 85
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Excel wildcard meta character formula compatibility

  Scenario Outline: Verify Excel wildcard formulas for COUNTIF, DCOUNT operations between AOO and Symphony
    Given the AOO application is launched successfully
    When I open the Excel sample file "<sampleFile>" with "<openApp>"
    Then the sample file should be loaded successfully
    And formulas with wildcards "*", "?", and "~" should work correctly as expected
    When I edit and save as an Excel file and open the sample file in Excel
    Then the operation should be successful
    When I open this Excel file in AOO and save as an ODS file, then load it in Symphony
    Then the file should be handled as "<odsResult>"
    When I open this ODS file in AOO and save as an Excel file again, then load it in Excel
    Then the file should be saved successfully and show no change when loaded in Excel

    Examples:
      | sampleFile                    | openApp   | odsResult            |
      | wildcard_countif.xls          | AOO       | Not support for now  |
      | wildcard_countif_2.xls        | AOO       | Not support for now  |
      | wildcard_dcount.xls           | Symphony  | Opened successfully  |