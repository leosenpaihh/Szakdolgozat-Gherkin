# Csoport: 127
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: In-place editing of Input Fields in read-only mode

  Background:
    Given the user has AOO Writer opened

  Scenario: Edit input fields in read-only mode for text input field
    When the user creates a new field by "Create->Field->Others..."
    And switches to Functions Tab
    And selects "Input field" in the Type list area
    And types the text that the user wants to display as a help tip
    And clicks Insert button
    And clicks OK button
    Then the reference is inserted in Frame successfully
    When the user saves the document as .odt file and changes file property to read-only
    And opens the document in read-only mode
    Then the user is able to edit Input Fields in read-only mode
    And the field shadings for Input Fields are visible in read-only mode

  Scenario: Edit input fields in read-only mode for user variable input field
    When the user creates a new field by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the user saves the document as .odt file and changes file property to read-only
    And opens the document in read-only mode
    Then the user is able to edit Input Fields in read-only mode
    And the field shadings for Input Fields are visible in read-only mode
