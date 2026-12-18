# Csoport: 42
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Functionality of Validity Dialog

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog pop up

  Scenario: Directly input value into shrink window
    When I switch to the 'Criteria' tab, select 'Cell range' from 'Allow' and click the 'Shrink' button
    Then the shrink window pop up
    When I directly input legal value into the shrink window (e.g. “$A.$C$12:$E$15”) and click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    Then I input legal character into the cell to check if the Criteria works
    And the Criteria works normally

  Scenario: Combine manual input and mouse select data to value field
    When I switch to the 'Criteria' tab, select 'Cell range' from 'Allow' and click the 'Shrink' button
    Then the shrink window pop up
    When I directly input legal value into the shrink window (e.g. “$A.$C$12:$E$15”) and click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    When I click the 'OK' button in the 'Validity' dialog
    And I input legal character into the cell to check if the Criteria works
    And the Criteria works normally
