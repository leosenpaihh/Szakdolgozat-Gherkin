# Csoport: 127
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: Edit Input Fields in Read-Only Mode

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Edit input fields in read-only document
    Given I create a new "<field_type>" field
    And I save the document as an .odt file
    And I change the file property to read-only
    When I open the document in read-only mode
    And I edit the input field
    Then the input field should be editable
    And the field shadings for input fields should be visible

    Examples:
      | field_type |
      | Input field |
      | User Variable |
