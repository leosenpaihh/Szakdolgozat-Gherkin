# Csoport: 42
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Validity Criteria Data Range Selection

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    When I open the Validity dialog from the Data menu
    And I switch to the Criteria tab
    And I select Cell range from the Allow dropdown
    And I click the Shrink button to open the Shrink window

  Scenario Outline: Input valid cell range into shrink window
    When I input a valid cell range "<range>" into the shrink window
    And I click the Shrink button
    And I click the OK button in the Validity dialog
    Then the Criteria should work normally when "<range>" is used

    Examples:
      | range          |
      | $A.$C$12:$E$15 |

  Scenario: Combine manual input and mouse selection for data range
    When I input a valid cell range "$A.$C$12:$E$15" into the shrink window
    And I click the Shrink button
    And I click the OK button in the Validity dialog
    Then the Validity settings should be applied successfully
