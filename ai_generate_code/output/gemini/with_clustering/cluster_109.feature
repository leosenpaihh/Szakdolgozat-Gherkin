# Cluster: 109
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 109
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-383_Data_-_Validity_-_Criteria_-check_input_field_format_type_Decimal_00055.html
Feature: Validity Criteria Decimal Input Format

Scenario: Verify decimal value input validation in Data Validity
Given a new spreadsheet is open
And a cell range is selected
And the Data Validity dialog is opened to the Criteria tab
When "Decimal" is selected from the "Allow" dropdown
Then the "Value" input field appears

Scenario Outline: Input valid decimal values
When the user inputs "<decimal_value>" into the "Value" field
And clicks "OK"
Then the Validity dialog is closed
And the Validity dialog can be reopened

Examples:
| decimal_value |
| 1.55555 |
| -2.7846153 |

Scenario Outline: Input invalid format types
When the user inputs "<invalid_input>" into the "Value" field
And clicks "OK"
Then an information message about invalid format appears

Examples:
| invalid_input |
| time |
| date |
| letters |

Scenario: Verify decimal input validation for between criteria
Given the "Decimal" criteria is selected
When "between" is selected from the "Data" dropdown
Then the "Maximum" and "Minimum" input fields appear
And the validation rules for "Decimal" are applied to "Maximum" and "Minimum" fields

