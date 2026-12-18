# Csoport: 44
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta Character for Spreadsheet Regular Expressions

  Background:
    Given the AOO application is launched
    And a sample ods file is opened with AOO

  Scenario Outline: Check formula functionality with wildcards
    When I check actual results for the formula "<formula>"
    Then the formula should work correctly as expected result
    And saving the sample file as Excel file should not be supported

  Examples:
    | formula  |
    | LOOKUP   |
    | HLOOKUP  |
    | MATCH    |
