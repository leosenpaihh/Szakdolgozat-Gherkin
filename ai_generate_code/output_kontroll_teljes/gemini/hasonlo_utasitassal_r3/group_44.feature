# Csoport: 44
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character support for spreadsheet regular expressions

  Background:
    Given the AOO application is launched

  Scenario Outline: Verify meta character support in spreadsheet formulas
    Given I open an ods sample file with <formula>
    Then the formulas with wildcards should work correctly
    And saving the sample file as an Excel file should not be supported

    Examples:
      | formula |
      | LOOKUP  |
      | HLOOKUP |
      | MATCH   |
