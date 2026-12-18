# Csoport: 85
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Validate Excel wildcard support in formulas

  Background:
    Given the AOO application is launched successfully

  Scenario Outline: Validate formula wildcard support for Excel files
    Given I open the excel sample file "<filename>" with the application
    Then the sample file should be loaded successfully
    And formulas with wildcard characters '*', '?', and '~' should work correctly
    When I edit and save the file as an Excel file
    And I open the saved file in Excel
    Then the operation should be successful
    When I open the excel file in AOO and save as an ODS file
    And I load the ODS file in the application
    Then the file should be opened successfully with no changes
    When I open this ODS file in AOO and save as an Excel file
    And I load the saved file in Excel
    Then the file should be saved successfully with no changes when loaded

    Examples:
      | filename             |
      | wildcard_countif.xls |
      | wildcard_dcount.xls  |
