# Csoport: 127
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: Edit of input fields in read-only mode

  Background:
    Given I have started AOO Writer

  Scenario Outline: In-place editing of Input Fields in read-only mode
    Given I create a new field by "<FieldType>"
    And I save the document as an .odt file
    And I change the file property to read-only
    When I open the document in read-only mode
    And I edit the input field
    Then I am able to edit the input field
    And the field shadings for the input field are visible

    Examples:
      | FieldType |
      | Input field |
      | User variable |
