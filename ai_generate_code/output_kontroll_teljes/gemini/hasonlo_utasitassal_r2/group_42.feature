# Csoport: 42
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Data Validity and Shrink Window Functionality

  Background:
    Given the application is launched
    And a new SC document is created
    And the Validity dialog is opened from the Data menu
    And the Criteria tab is selected
    And Cell range is selected from the Allow dropdown
    When the Shrink button is clicked

  Scenario Outline: Input valid range into the shrink window
    When I directly input <range> into the shrink window
    And click the Shrink button
    Then the shrink window closes and the Validity dialog is visible
    And I click the OK button in the Validity dialog
    And I input a legal character into a cell to verify the Criteria works

    Examples:
      | range              |
      | $A.$C$12:$E$15     |

  Scenario: Combine manual input and mouse select data
    When I directly input $A.$C$12:$E$15 into the shrink window
    And click the Shrink button
    Then the shrink window closes and the Validity dialog is visible
    And I click the OK button in the Validity dialog
