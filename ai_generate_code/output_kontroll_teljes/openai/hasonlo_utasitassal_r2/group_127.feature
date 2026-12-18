# Csoport: 127
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: In-place editing of Input Fields in read-only mode

  Background:
    Given I open AOO Writer

  Scenario Outline: Edit input fields in read-only mode
    When I create a new field by "Create->Field->Others..."
    And I save the document as a .odt file and change the file property to read-only
    And I open the document in read-only mode
    And I edit the input fields
    Then I should be able to edit the input fields in read-only mode
    And I check the field shadings for input fields
    Then the field shadings for input fields should be visible in read-only mode

  Examples:
    | Test Case                       |
    | AOOTest-2041_Text_Input_Field   |
    | AOOTest-2046_User_Variable_Input_Field |
