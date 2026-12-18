# Csoport: 42
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Validate input methods in Shrink Window

  Background:
    Given the application is launched successfully
    And a new SC document is created successfully
    And the 'Validity' dialog is open

  Scenario Outline: Validate direct input into shrink window
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I click the 'Shrink' button
    And I directly input a legal value "<input_value>" into the shrink window
    And I click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
    And I input a legal character into the cell
    Then the criteria should work normally

  Examples:
    | input_value           |
    | "$A.$C$12:$E$15"     |

  Scenario Outline: Validate combine manual input and mouse select data
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow'
    And I click the 'Shrink' button
    And I directly input a legal value "<input_value>" into the shrink window
    And I click the 'Shrink' button
    Then the shrink window closes and I switch back to the 'Validity' dialog
    And I click the 'OK' button in the 'Validity' dialog
    And I input a legal character into the cell
    Then the criteria should work normally

  Examples:
    | input_value           |
    | "$A.$C$12:$E$15"     |
