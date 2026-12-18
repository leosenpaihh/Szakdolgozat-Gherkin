# Csoport: 85
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Excel wildcard meta character formula compatibility

  Scenario: COUNTIF wildcard handling in AOOTest-327 with second sample file
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_countif.xls" with AOO
    Then the sample file should load successfully
    And formulas using wildcard characters "*", "?", and "~" should calculate correctly
    When the user edits and saves the file as an Excel file
    And the saved file is opened in Excel
    Then the operation should succeed
    When the user opens the Excel file in AOO and saves it as an ODS file
    And the ODS file is loaded in Symphony
    Then Symphony support is not expected for now
    When the user opens the ODS file in AOO and saves it again as an Excel file
    And the file is loaded in Excel
    Then the file should save successfully and remain unchanged when opened in Excel

  Scenario: COUNTIF wildcard handling in AOOTest-327 with primary sample file
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_countif.xls" with AOO
    Then the sample file should load successfully
    And formulas using wildcard characters "*", "?", and "~" should calculate correctly
    When the user edits and saves the file as an Excel file
    And the saved file is opened in Excel
    Then the operation should succeed
    When the user opens the Excel file in AOO and saves it as an ODS file
    And the ODS file is loaded in Symphony
    Then Symphony support is not expected for now
    When the user opens the ODS file in AOO and saves it again as an Excel file
    And the file is loaded in Excel
    Then the file should save successfully and remain unchanged when opened in Excel

  Scenario: DCOUNT wildcard handling in AOOTest-329
    Given the application is launched
    Then AOO should launch successfully
    When the user opens the Excel sample file "wildcard_dcount.xls" with Symphony
    Then the sample file should load successfully
    And formulas using wildcard characters "*", "?", and "~" should calculate correctly
    When the user edits and saves the file as an Excel file
    And the saved file is opened in Excel
    Then the file should open successfully and remain unchanged when opened in Excel
    When the user opens the Excel file in AOO and saves it as an ODS file
    And the ODS file is loaded in Symphony
    Then the file should open successfully and remain unchanged when opened in AOO
    When the user opens the ODS file in AOO and saves it again as an Excel file
    And the file is loaded in Excel
    Then the file should save successfully and remain unchanged when opened in Excel
