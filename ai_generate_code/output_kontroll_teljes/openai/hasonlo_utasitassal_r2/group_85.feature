# Csoport: 85
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character for Excel wildcard functionality

  Background:
    Given the application is launched successfully

  Scenario Outline: Test Excel wildcard functionality with sample files
    When I open excel sample file '<sample_file>' with <application>
    Then the sample file should be loaded successfully
    And I check actual results
    And I edit and save as Excel file, then open the sample file in excel
    Then the operation should be successful
    And I open this excel file in <application> and save as ODS file, then load it in symphony
    Then it should show not supported for now
    And I open this ODS file in <application> and save as Excel file again, then load it in excel
    Then the file should be saved successfully and show no change when loaded in excel

  Examples:
    | sample_file              | application |
    | wildcard_countif.xls     | AOO         |
    | wildcard_countif.xls     | AOO         |
    | wildcard_dcount.xls      | Symphony     |
