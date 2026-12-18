# Cluster: 109
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 109
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-383_Data_-_Validity_-_Criteria_-check_input_field_format_type_Decimal_00055.html
Feature: Check Input Field Format Type for Decimal

  Background:
    Given I have opened the validity dialog

  Scenario: Valid input for Decimal
    When I select a cell range and click menu 'Data - Validity', then select Criteria tab
    And I select 'Decimal' from 'Allow'
    Then the input field 'Value' appears
    When I input 1.55555 into 'Value' and click ok
    Then the validity dialog is closed

  Scenario: Invalid input for Decimal
    When I open the validity dialog again and input -2.7846153
    Then the validity dialog is closed

    When I open the validity dialog again and input time into 'Value' and click ok
    Then an information about invalid format appears

    When I input date into 'Value' and click ok
    Then an information about invalid format appears

    When I input some letters into 'Value' and click ok
    Then an information about invalid format appears

  Scenario: Valid input for Decimal with between criteria
    When I select 'between' from 'Data'
    Then the input field 'Maximum' * 'Minimum' appears
    And I repeat the previous invalid input scenarios for 'Maximum' * 'Minimum'

