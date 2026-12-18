# Cluster: 109
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 109
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-383_Data_-_Validity_-_Criteria_-check_input_field_format_type_Decimal_00055.html
Feature: Validity Criteria Decimal Input Field Format Check

Scenario: Validate Decimal format input field for Data Validity Criteria
Given a new spreadsheet is open
And a cell range is selected
When the user clicks menu "Data -> Validity"
And selects the Criteria tab
And selects "Decimal" from "Allow"
Then the input field "Value" appears
When the user inputs "1.55555" into "Value"
And clicks OK
Then the Validity dialog is closed
When the user opens the Validity dialog again
And inputs "-2.7846153"
And clicks OK
Then the Validity dialog is closed
When the user opens the Validity dialog again
And inputs a time value into "Value"
And clicks OK
Then an information about invalid format appears
When the user inputs a date value into "Value"
And clicks OK
Then an information about invalid format appears
When the user inputs letters into "Value"
And clicks OK
Then an information about invalid format appears
When the user selects "between" from "Data"
Then the input fields "Maximum" and "Minimum" appear
When the user repeats the input validation steps for "Maximum" and "Minimum"
Then the same format validation behavior is observed for "Maximum" and "Minimum"

