# Csoport: 85
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character support for Excel wildcard functions

  Background:
    Given the AOO application is launched

  Scenario Outline: Verify wildcard support for <Function> functions in Excel files
    Given I open the excel sample file "<Filename>" with "<Application>"
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' should work correctly
    When I edit and save the file as Excel format
    And I open the saved file in Excel
    Then the file should be opened successfully with no changes
    When I open the excel file in AOO and save as ODS file
    And I load the ODS file in "<Symphony_Support>"
    Then the operation result should be "<Support_Status>"
    When I open the ods file in AOO and save as Excel file again
    And I load the file in Excel
    Then the file should be saved successfully and no change when load it in excel

    Examples:
      | Function | Filename            | Application | Symphony_Support | Support_Status       |
      | COUNTIF  | wildcard_countif.xls| AOO         | symphony         | Not support for now  |
      | DCOUNT   | wildcard_dcount.xls | symphony    | symphony         | File should be opened |
