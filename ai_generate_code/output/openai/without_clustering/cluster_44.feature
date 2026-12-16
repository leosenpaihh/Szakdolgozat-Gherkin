# Cluster: 44
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
Feature: Meta character for Spreadsheet regular expression in LOOKUP

  Background:
    Given the AOO application is launched
    And the ods sample file is opened

  Scenario: Verify the functionality of formulas with wildcard characters in LOOKUP
    When I check the actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' should work correctly
    But saving the sample file as an Excel file should not be supported

# Source: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
Feature: Meta character for Spreadsheet regular expression in HLOOKUP

  Background:
    Given the AOO application is launched
    And the ods sample file is opened successfully

  Scenario: Validate formulas with wildcard characters in HLOOKUP
    When checking actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    And saving the sample file as an Excel file is not supported

# Source: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
Feature: Meta character for Spreadsheet regular expression

  Background:
    Given the AOO application is installed

  Scenario: Verify handling of meta characters in regular expressions
    When I launch the AOO application
    Then AOO launched successfully
    When I open the ods sample file with AOO
    Then the sample file should be loaded successfully
    When I check actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When I save the sample file as an Excel file
    Then it should indicate that the operation is not supported

