# Csoport: 85
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character for Excel wildcard in AOO

  Background:
    Given Launch application

  Scenario: COUNTIF with wildcard
    When Open excel sample file 'wildcard_countif.xls' with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
    When Edit and save as Excel file, then open the sample file in excel
    Then Operation successfully
    When Open this excel file in AOO and save as ODS file, then load it in symphony
    Then Not support for now
    When Open this ods file in AOO and save as Excel file again, then load it in excel
    Then File should be saved successfully and no change when load it in excel

  Scenario: DCOUNT with wildcard
    When Open excel sample file 'wildcard_dcount.xls' with symphony
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
    When Edit and save as Excel file, then open the sample file in excel
    Then File should be opened successfully and no change when load it in excel
    When Open this excel file in AOO and save as ODS file, then load it in symphony
    Then File should be opened successfully and no change when load it in AOO
    When Open this ods file in AOO and save as Excel file again, then load it in excel
    Then File should be saved successfully and no change when load it in excel
