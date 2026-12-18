# Csoport: 0
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Field Names are no longer shown for Input Fields

  Background:
    Given AOO is started successfully

  Scenario Outline: No field names shown for input fields in Writer
    When the user starts AOO Writer
    And the user creates a new field by "<creation_steps>"
    Then the reference is inserted in the frame successfully
    When the user checks the field name in the text area
    Then field names are no longer shown for the input field

    Examples:
      | creation_steps                                                                                                                                                                                                                                                                                                                                                      |
      | Create->Field->Others...                                                                                                                                                                                                                                                                                                                                            |
      | Create->Field->Others..., switch to Functions Tab, select "Input field" in the Type list area, type the text to display as a help tip when resting the mouse pointer over the field, click Insert button, click OK button                                                                                                                                          |
