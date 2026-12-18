# Csoport: 44
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expressions

  Background:
    Given the AOO application is launched
    And the ods sample file is opened with AOO

  Scenario Outline: Verify formula functionality with wildcard characters
    When I check actual results for "<formula>"
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    And I try to save the sample file as an Excel file
    Then the result should be "Not support."

  Examples:
    | formula     |
    | LOOKUP      |
    | HLOOKUP     |
    | MATCH       |
