# Csoport: 44
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expression formulas

  Background:
    Given Launch AOO application
    Then AOO launched successfully
    When Open ods sample file with AOO
    Then Sample file should be loaded successfully

  Scenario Outline: Meta characters work correctly in spreadsheet formulas
    When Check actual results for formula <formula> with meta characters <metaCharacters>
    Then Formulas with wildcard <metaCharacters> can work correctly as expected result
    When Save the sample file as Excel file
    Then Not support

    Examples:
      | formula | metaCharacters |
      | LOOKUP  | '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' |
      | HLOOKUP | '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' |
      | MATCH   | '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' |
