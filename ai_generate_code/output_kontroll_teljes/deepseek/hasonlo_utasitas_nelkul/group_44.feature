# Csoport: 44
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta characters for Spreadsheet regular expressions in formulas

  Scenario: Meta characters for Spreadsheet regular expression in LOOKUP formula
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

  Scenario: Meta characters for Spreadsheet regular expression in HLOOKUP formula
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

  Scenario: Meta characters for Spreadsheet regular expression in MATCH formula
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support
