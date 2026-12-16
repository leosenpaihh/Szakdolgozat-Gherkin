# Cluster: 44
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Meta character support for spreadsheet regular expression formulas

  Scenario Outline: Verify meta characters in <formula> formula
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    And Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

    Examples:
      | formula  |
      | LOOKUP   |
      | HLOOKUP  |
      | MATCH    |