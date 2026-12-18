# Cluster: 85
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Support for Excel wildcard meta-characters in AOO

  Background:
    Given the AOO application is launched

  Scenario Outline: Verify wildcard meta-characters processing in <File>
    Given I open the excel sample file "<File>"
    Then the sample file should be loaded successfully
    And formulas with wildcard '*', '?', and '~' should work correctly
    When I edit and save the file as Excel format and open it in Excel
    Then the operation should be successful
    And I open this file in AOO and save as ODS format
    And I load the ODS file in the application
    Then the ODS file should be loaded successfully
    When I open this ODS file in AOO and save as Excel format again
    And I load it in Excel
    Then the file should be saved successfully and remain unchanged

    Examples:
      | File                 |
      | wildcard_countif.xls |
      | wildcard_dcount.xls  |