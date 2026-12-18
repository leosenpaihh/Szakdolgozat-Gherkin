# Csoport: 85
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character support for Excel wildcard functions

  Scenario: Verify wildcard support in COUNTIF for Excel files
    Given the AOO application is launched
    When I open the excel sample file "wildcard_countif.xls" with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcard "*", "?", and "~" should work correctly
    When I edit and save the file as an Excel file
    And I open the saved file in Excel
    Then the operation should be successful
    When I open this excel file in AOO and save as an ODS file
    And I load it in symphony
    Then the operation should not be supported
    When I open this ODS file in AOO and save as an Excel file again
    And I load it in Excel
    Then the file should be saved successfully and show no changes

  Scenario: Verify wildcard support in DCOUNT for Excel files
    Given the AOO application is launched
    When I open the excel sample file "wildcard_dcount.xls" with symphony
    Then the sample file should be loaded successfully
    And formulas with wildcard "*", "?", and "~" should work correctly
    When I edit and save the file as an Excel file
    And I open the saved file in Excel
    Then the file should be opened successfully and show no changes
    When I open this excel file in AOO and save as an ODS file
    And I load it in symphony
    Then the file should be opened successfully and show no changes
    When I open this ODS file in AOO and save as an Excel file again
    And I load it in Excel
    Then the file should be saved successfully and show no changes
