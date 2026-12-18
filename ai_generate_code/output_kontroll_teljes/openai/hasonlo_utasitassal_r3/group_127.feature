# Csoport: 127
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: In-place editing of Input Fields in read-only mode

  Background:
    Given I have opened AOO Writer

  Scenario Outline: Editing input fields in read-only mode
    When I create a new field by "<field_creation_steps>"
    Then "<field_insertion_result>"
    And I save the document as an .odt file and change the file property to read-only
    When I open the document in read-only mode and edit input fields
    Then I should be able to edit input fields in read-only mode
    And "<field_shading_result>"

  Examples:
    | field_creation_steps                                                                                   | field_insertion_result                                      | field_shading_result                                              |
    | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button. | The reference was inserted in Frame successfully            | Also the field shadings for Input Fields are visible in read-only mode. |
    | Create a new field by "Create->Field->Others...",                                                         | The reference was inserted in Frame successfully            | Also the field shadings for Input Fields are visible in read-only mode. |
