# Csoport: 42
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Validate Data Entry in Shrink Window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    When I click 'Data-)Validity...'
    Then 'Validity' dialog should pop up

  Scenario: Directly input legal value into shrink window
    When I switch to the 'Criteria' tab
    And select 'Cell range' from 'Allow'
    And click 'Shrink' button
    Then shrink window should pop up
    When I directly input legal value into shrink window (e.g., “$A.$C$12:$E$15”) 
    And click 'Shrink' button
    Then shrink window should close and switch back to 'Validity' dialog
    When I click 'OK' button in 'Validity' dialog
    And input legal character into cell to check if the Criteria works
    Then Criteria should work normally

  Scenario: Combine manual input and mouse select data to value field
    When I switch to the 'Criteria' tab
    And select 'Cell range' from 'Allow'
    And click 'Shrink' button
    Then shrink window should pop up
    When I directly input legal value into shrink window (e.g., “$A.$C$12:$E$15”) 
    And click 'Shrink' button
    Then shrink window should close and switch back to 'Validity' dialog
    When I click 'OK' button in 'Validity' dialog
    Then Criteria should work normally
