# Cluster: 44
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Meta character for Spreadsheet regular expression

  Background:
    Given Launch AOO application.
    Then AOO launched successfully.
    And Open ods sample file with AOO.
    Then Sample file should be loaded successfully.

  Scenario Outline: Check actual results for different formulas
    When Check actual results.
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result.
    And Save the sample file as Excel file.
    Then Not support.

  Examples:
    | Formula                |
    | LOOKUP                 |
    | HLOOKUP                |
    | MATCH                  |