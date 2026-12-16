# Cluster: 42
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
Feature: Validity Data Criteria Shrink Window Functionality

  Scenario: Directly input value into shrink window
    Given the application is launched successfully
    And a new SC document is created successfully
    When I click 'Data' then 'Validity'
    Then the 'Validity' dialog pops up
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I click the 'Shrink' button
    Then the shrink window pops up
    When I directly input the legal value "$A.$C$12:$E$15" into the shrink window
    And I click the 'Shrink' button
    Then the shrink window closes and switches back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    And I input a legal character into the cell
    Then the criteria should work normally

# Source: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html
Feature: Validate manual input and mouse selection in Validity dialog

  Scenario: Function combine manual input and mouse select data to value field
    Given the application is launched successfully
    And a new SC document is created
    When I open Data Validity dialog
    And I switch to the Criteria tab
    And I select Cell range from Allow dropdown
    And I click the Shrink button
    And I input "$A.$C$12:$E$15" into the shrink window
    And I click the Shrink button in the shrink window
    Then the shrink window closes and focus returns to the Validity dialog
    When I click the OK button in the Validity dialog
    Then the document is updated with the validity criteria

