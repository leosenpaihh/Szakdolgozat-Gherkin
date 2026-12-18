# Csoport: 44
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expression

  Background:
    Given I launch AOO application
    Then AOO launched successfully

  Scenario: Test LOOKUP formula with meta characters
    When I open ods sample file with AOO
    Then Sample file should be loaded successfully
    And I check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    And I save the sample file as Excel file
    Then Not support

  Scenario: Test HLOOKUP formula with meta characters
    When I open ods sample file with AOO
    Then Sample file should be loaded successfully
    And I check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    And I save the sample file as Excel file
    Then Not support

  Scenario: Test MATCH formula with meta characters
    When I open ods sample file with AOO
    Then Sample file should be loaded successfully
    And I check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    And I save the sample file as Excel file
    Then Not support
