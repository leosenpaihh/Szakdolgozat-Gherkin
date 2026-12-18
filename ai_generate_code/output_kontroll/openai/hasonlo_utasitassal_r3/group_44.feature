# Csoport: 44
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Meta character for Spreadsheet regular expressions

  Background: 
    Given the user has launched AOO application

  Scenario Outline: Verify Spreadsheet regular expression formulas
    When the user opens ods sample file with AOO
    Then the sample file should be loaded successfully
    And the actual results should be "<actual_result>"
    And the user saves the sample file as Excel file
    Then the result should be "Not support."

  Examples:
    | actual_result                                                                                          |
    | Formulas with wildcard   '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}'  can work correctly as expected result. |
    | Formulas with wildcard   '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}'  can work correctly as expected result. |
    | Formulas with wildcard   '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}'  can work correctly as expected result. |
