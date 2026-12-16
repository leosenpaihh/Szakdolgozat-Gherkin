# Cluster: 42
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
Feature: Input Value into Shrink Window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Directly input legal value into shrink window
    When I click 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    When I switch to the 'Criteria' tab, select 'Cell range' from 'Allow' and click the 'Shrink' button
    Then the shrink window should pop up
    When I directly input a legal value into the shrink window (e.g., "¬$A.$C$12:$E$15") and click the 'Shrink' button
    Then the shrink window should close and switch back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    Then I should input a legal character into the cell to check if the criteria works
    And the criteria should work normally

# Source: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html
Feature: Data Validity Functionality

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully

  Scenario: Input legal value and validate
    When I click on 'Data-)Validity...'
    Then the 'Validity' dialog should pop up
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I click the 'Shrink' button
    Then a shrink window should pop up
    When I directly input the legal value "$A.$C$12:$E$15" into the shrink window
    And I click the 'Shrink' button
    Then the shrink window should close and switch back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    Then it should complete the validation process

