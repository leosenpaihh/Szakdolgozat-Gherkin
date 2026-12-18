# Csoport: 42
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Data Validity Shrink Window Functionality

Background:
Given the application is launched successfully
And a new SC document is created
And the Data Validity dialog is opened
And the Criteria tab is selected
And Cell range is selected from Allow
And the Shrink button is clicked

Scenario: Input legal value directly into shrink window
When I directly input the legal value "$A.$C$12:$E$15" into the shrink window
And I click the Shrink button
Then the shrink window closes and focus returns to the Validity dialog
And I click the OK button in the Validity dialog
And I input a legal character into the cell to verify the criteria works normally

Scenario: Combine manual input and mouse selection in value field
When I directly input the legal value "$A.$C$12:$E$15" into the shrink window
And I click the Shrink button
Then the shrink window closes and focus returns to the Validity dialog
And I click the OK button in the Validity dialog
