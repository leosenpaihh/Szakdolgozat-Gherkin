# Cluster: 44
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
Feature: Meta character for Spreadsheet regular expression LOOKUP

  Scenario: Validate meta characters in LOOKUP function
    Given I launch the AOO application
    When I open the ods sample file with AOO
    Then the formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')' should work correctly
    And I save the sample file as an Excel file
    But the operation is not supported

# Source: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
Feature: Meta character for Spreadsheet regular expression HLOOKUP

Scenario: Verify HLOOKUP supports spreadsheet regular expression meta characters
Given the AOO application is launched
And an ODS sample file is opened
When the HLOOKUP formula contains meta characters '*', '?', '^', '$', '+', '.', '\', '(', '[', '{', '|', ')', ']', '}'
Then the formula should work correctly
And the sample file is saved as an Excel file
But the format is not supported

# Source: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
Feature: Meta character for Spreadsheet regular expression MATCH

  Scenario: Verify meta characters work in Spreadsheet MATCH formulas
    Given the AOO application is launched
    When I open the ods sample file
    Then the formulas containing wildcard characters "*", "?", "^", "$", "+", ".", "\", "(", "{", "|", and "}" should work correctly
    And saving the sample file as an Excel file should not be supported

