# Csoport: 85
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character for Excel wildcard functions

  Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF 2
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_countif.xls" with AOO
    Then the sample file should be loaded successfully
    When the user checks the actual results
    Then formulas with wildcard "*", "?", and "~" should work correctly as expected
    When the user edits and saves the file as an Excel file then opens the sample file in Excel
    Then the operation should succeed
    When the user opens this Excel file in AOO and saves it as an ODS file then loads it in Symphony
    Then it should not be supported for now
    When the user opens this ODS file in AOO and saves it as an Excel file again then loads it in Excel
    Then the file should be saved successfully and no change should occur when loaded in Excel

  Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_countif.xls" with AOO
    Then the sample file should be loaded successfully
    When the user checks the actual results
    Then formulas with wildcard "*", "?", and "~" should work correctly as expected
    When the user edits and saves the file as an Excel file then opens the sample file in Excel
    Then the operation should succeed
    When the user opens this Excel file in AOO and saves it as an ODS file then loads it in Symphony
    Then it should not be supported for now
    When the user opens this ODS file in AOO and saves it as an Excel file again then loads it in Excel
    Then the file should be saved successfully and no change should occur when loaded in Excel

  Scenario: AOOTest-329 Meta character for Excel wildcard DCOUNT
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_dcount.xls" with Symphony
    Then the sample file should be loaded successfully
    When the user checks the actual results
    Then formulas with wildcard "*", "?", and "~" should work correctly as expected
    When the user edits and saves the file as an Excel file then opens the sample file in Excel
    Then the file should be opened successfully and no change should occur when loaded in Excel
    When the user opens this Excel file in AOO and saves it as an ODS file then loads it in Symphony
    Then the file should be opened successfully and no change should occur when loaded in AOO
    When the user opens this ODS file in AOO and saves it as an Excel file again then loads it in Excel
    Then the file should be saved successfully and no change should occur when loaded in Excel
