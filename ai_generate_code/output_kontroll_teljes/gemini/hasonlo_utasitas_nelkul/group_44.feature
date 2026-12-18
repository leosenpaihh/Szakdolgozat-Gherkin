# Csoport: 44
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Spreadsheet regular expression support for lookup formulas

  Background:
    Given the AOO application is launched

  Scenario: Verify meta character support in LOOKUP formulas
    Given I open an ods sample file with AOO
    Then formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')' should work correctly
    And saving the sample file as an Excel file is not supported

  Scenario: Verify meta character support in HLOOKUP formulas
    Given I open an ods sample file with AOO
    Then formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')' should work correctly
    And saving the sample file as an Excel file is not supported

  Scenario: Verify meta character support in MATCH formulas
    Given I open an ods sample file with AOO
    Then formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')' should work correctly
    And saving the sample file as an Excel file is not supported
