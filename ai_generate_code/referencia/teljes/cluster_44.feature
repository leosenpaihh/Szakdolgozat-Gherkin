# Cluster: 44
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 44

# Source: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
    Scenario: AOOTest-331 Meta character for Spreadsheet regular expression LOOKUP
        Given Launch AOO application.
        Then AOO launched successfully.
        When Open ods sample file with AOO.
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result.
        When Save the sample file as Excel file.
        Then Not support.

# Source: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
    Scenario: AOOTest-330 Meta character for Spreadsheet regular expression HLOOKUP
        Given Launch AOO application.
        Then AOO launched successfully.
        When Open ods sample file with AOO .
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result.
        When Save the sample file as Excel file.
        Then Not support.

# Source: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html
    Scenario: AOOTest-333 AOO4.0Meta character for Spreadsheet regular expression MATCH
        Given Launch AOO application.
        Then AOO launched successfully.
        When Open ods sample file with AOO.
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result.
        When Save the sample file as Excel file.
        Then Not support.
