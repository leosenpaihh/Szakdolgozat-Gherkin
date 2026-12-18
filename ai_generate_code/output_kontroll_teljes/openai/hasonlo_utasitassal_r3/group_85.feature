# Csoport: 85
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
# Teszt: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
# Teszt: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html

Feature: Meta character support for Excel wildcards in AOO

  Background:
    Given the sample file "wildcard_countif.xls"

  Scenario Outline: Validate behavior of AOO with Excel wildcards
    When I launch the application
    Then AOO should be launched successfully
    
    When I open the excel sample file "<sample_file>"
    Then the sample file should be loaded successfully
    
    When I check actual results
    Then formulas with wildcard '*' ; '?' ; '~' can work correctly as expected result
    
    When I edit and save as Excel file, then open the sample file in Excel
    Then the operation should be successful
    
    When I open this Excel file in AOO and save as ODS file, then load it in Symphony
    Then it should not be supported for now
    
    When I open this ODS file in AOO and save as Excel file again, then load it in Excel
    Then the file should be saved successfully and no change when loaded in Excel

  Examples:
    | sample_file                   |
    | wildcard_countif.xls         |
    | wildcard_dcount.xls          |
