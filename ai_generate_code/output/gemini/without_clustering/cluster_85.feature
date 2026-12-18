# Cluster: 85
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
Feature: Meta character for Excel wildcard COUNTIF

  Scenario: Verify wildcard characters in AOO and Excel interoperability
    Given the application is launched successfully
    When I open the excel sample file 'wildcard_countif.xls' with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' should work correctly
    When I edit and save the file as an Excel file
    And I open the sample file in Excel
    Then the operation should be successful
    When I open this Excel file in AOO
    And I save it as an ODS file
    And I load it in Symphony
    Then it should not be supported for now
    When I open this ODS file in AOO
    And I save it as an Excel file again
    And I load it in Excel
    Then the file should be saved successfully and have no changes when loaded in Excel

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
Feature: Meta character for Excel wildcard COUNTIF

  Scenario: Verify wildcard characters in COUNTIF formulas between AOO and Excel
    Given AOO is launched successfully
    When I open the excel sample file 'wildcard_countif.xls' with AOO
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' should work correctly
    When I edit and save the file as an Excel file
    And I open the saved file in Excel
    Then the operation should be successful
    When I open this excel file in AOO and save it as an ODS file
    Then it should not be supported in symphony for now
    When I open this ODS file in AOO and save it as an Excel file again
    And I load it in excel
    Then the file should be saved successfully
    And there should be no changes when loaded in excel

# Source: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html
Feature: Meta character for Excel wildcard DCOUNT

  Scenario: Verify DCOUNT function with wildcards in Apache OpenOffice
    Given AOO is launched successfully
    When I open the excel sample file 'wildcard_dcount.xls' with symphony
    Then the sample file should be loaded successfully
    And formulas with wildcards '*', '?', and '~' should work correctly as expected
    When I edit and save as an Excel file
    And I open the saved file in Excel
    Then the file should be opened successfully with no changes
    When I open this excel file in AOO and save as ODS file
    And I load the ODS file in symphony
    Then the file should be opened successfully with no changes
    When I open this ODS file in AOO and save as an Excel file again
    And I load the file in Excel
    Then the file should be saved successfully with no changes

