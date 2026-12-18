# Csoport: 44
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta characters for Spreadsheet regular expressions in formulas

  Scenario Outline: Verify meta characters work correctly in spreadsheet formulas
    Given the AOO application is launched successfully
    When the user opens an ODS sample file with AOO
    Then the sample file should load successfully
    And formulas containing the meta character "<character>" with <formula> should work correctly as expected
    But saving the sample file as an Excel file is not supported

    Examples:
      | character | formula |
      | *         | LOOKUP  |
      | ?         | LOOKUP  |
      | ^         | LOOKUP  |
      | $         | LOOKUP  |
      | +         | LOOKUP  |
      | .         | LOOKUP  |
      | \         | LOOKUP  |
      | (         | LOOKUP  |
      | {         | LOOKUP  |
      | \|        | LOOKUP  |
      | )         | LOOKUP  |
      | }         | LOOKUP  |
      | *         | HLOOKUP |
      | ?         | HLOOKUP |
      | ^         | HLOOKUP |
      | $         | HLOOKUP |
      | +         | HLOOKUP |
      | .         | HLOOKUP |
      | \         | HLOOKUP |
      | (         | HLOOKUP |
      | {         | HLOOKUP |
      | \|        | HLOOKUP |
      | )         | HLOOKUP |
      | }         | HLOOKUP |
      | *         | MATCH   |
      | ?         | MATCH   |
      | ^         | MATCH   |
      | $         | MATCH   |
      | +         | MATCH   |
      | .         | MATCH   |
      | \         | MATCH   |
      | (         | MATCH   |
      | {         | MATCH   |
      | \|        | MATCH   |
      | )         | MATCH   |
      | }         | MATCH   |
