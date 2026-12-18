# Csoport: 85
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Excel Wildcard Meta Character Formula Compatibility

  Background:
    Given the AOO application is launched successfully

  Scenario Outline: Verify wildcard COUNTIF formulas in Excel sample files
    When I open excel sample file "<sample_file>" with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', '~' work correctly as expected
    When I edit and save as an Excel file and open the sample file in excel
    Then the operation succeeds
    When I open this excel file in AOO and save as an ODS file, then load it in symphony
    Then the file should be saved and opened successfully
    When I open this ods file in AOO and save as an Excel file again, then load it in excel
    Then the file should be saved successfully and no change when loaded in excel

    Examples:
      | sample_file                    |
      | wildcard_countif.xls           |
      | wildcard_countif_2.xls         |

  Scenario: Verify wildcard DCOUNT formulas in Excel sample file
    When I open excel sample file "wildcard_dcount.xls" with symphony
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', '~' work correctly as expected
    When I edit and save as an Excel file and open the sample file in excel
    Then the file should be opened successfully and no change when loaded in excel
    When I open this excel file in AOO and save as an ODS file, then load it in symphony
    Then the file should be opened successfully and no change when loaded in AOO
    When I open this ods file in AOO and save as an Excel file again, then load it in excel
    Then the file should be saved successfully and no change when loaded in excel
