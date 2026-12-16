# Cluster: 44
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
Feature: Meta character for Spreadsheet regular expression LOOKUP

  Scenario: Verify meta characters work in LOOKUP formulas
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

# Source: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
Feature: Meta character for Spreadsheet regular expression in HLOOKUP

  Scenario: Verify meta characters work correctly in HLOOKUP formulas
    Given AOO application is launched successfully
    When I open the ods sample file with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcard meta characters '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected
    When I save the sample file as Excel file
    Then the save operation should not be supported

# Source: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
Feature: Meta character for Spreadsheet regular expression MATCH

  Scenario: Verify meta characters in MATCH formula
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    And Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

