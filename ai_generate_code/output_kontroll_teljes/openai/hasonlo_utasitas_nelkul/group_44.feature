# Csoport: 44
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expression

  Background: 
    Given AOO application is installed

  Scenario: Lookup with Meta characters
    When Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

  Scenario: HLookup with Meta characters
    When Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

  Scenario: Match with Meta characters
    When Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support
