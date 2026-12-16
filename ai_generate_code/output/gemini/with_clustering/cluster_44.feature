# Cluster: 44
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Meta character support for Spreadsheet regular expressions

  Background:
    Given the AOO application is launched

  Scenario Outline: Verify meta characters work with spreadsheet functions
    Given I open an ODS sample file for "<formula>"
    Then the formula with wildcard characters should work correctly
    But saving the file as an Excel file is not supported

    Examples:
      | formula |
      | LOOKUP  |
      | HLOOKUP |
      | MATCH   |