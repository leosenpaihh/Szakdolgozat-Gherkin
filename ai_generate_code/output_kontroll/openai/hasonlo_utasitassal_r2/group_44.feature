# Csoport: 44
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expression

  Background:
    Given the AOO application is launched
    And a sample ods file is opened with AOO

  Scenario Outline: Validate meta characters for spreadsheet functions
    When checking actual results
    Then formulas with wildcard "<wildcards>" can work correctly as expected result
    And the sample file should not support saving as an Excel file

  Examples: 
    | wildcards                        |
    | '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')'  |
    | '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')'  |
    | '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')'  |
