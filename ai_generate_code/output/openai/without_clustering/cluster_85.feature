# Cluster: 85
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
Feature: Meta character for Excel wildcard COUNTIF

  Background:
    Given the application is launched
    And the Excel sample file 'wildcard_countif.xls' is opened

  Scenario: Verify functionality of formulas with wildcards in AOO
    When actual results are checked
    Then formulas with wildcard '*' and '?' and '~' should work correctly as expected

  Scenario: Edit and save Excel file
    When the Excel file is edited and saved
    Then the operation should be successful

  Scenario: Open Excel file in AOO and save as ODS
    When this Excel file is opened in AOO and saved as ODS
    Then it should not support loading in Symphony

  Scenario: Re-open ODS in AOO and save as Excel
    When the ODS file is opened in AOO and saved as an Excel file
    Then the file should be saved successfully with no changes when loaded in Excel

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
Feature: AOO Test for Excel Wildcard Functionality

  Background:
    Given the application is launched successfully

  Scenario: Validate wildcard functions in Excel file
    When I open the excel sample file 'wildcard_countif.xls' with AOO
    Then the sample file should be loaded successfully
    And I check actual results
    Then formulas with wildcard '*', '?', '~' can work correctly as expected result
    When I edit and save as Excel file and then open the sample file in Excel
    Then the operation should be successful
    When I open this Excel file in AOO and save as ODS file and then load it in Symphony
    Then it should not support for now
    When I open this ODS file in AOO and save as Excel file again and then load it in Excel
    Then the file should be saved successfully and no change when loaded in Excel

# Source: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html
Feature: Meta character for Excel wildcard DCOUNT

  Background:
    Given the AOO application is launched successfully

  Scenario: Validate Excel file with wildcard formulas
    When I open the excel sample file 'wildcard_dcount.xls' with symphony
    Then the sample file should be loaded successfully
    And I check actual results
    Then formulas with wildcard '*' and '?' and '~' can work correctly as expected result
    When I edit and save as Excel file, then open the sample file in excel
    Then the file should be opened successfully and no change when load it in excel
    When I open this excel file in AOO and save as ODS file, then load it in symphony
    Then the file should be opened successfully and no change when load it in AOO
    When I open this ods file in AOO and save as Excel file again, then load it in excel
    Then the file should be saved successfully and no change when load it in excel

