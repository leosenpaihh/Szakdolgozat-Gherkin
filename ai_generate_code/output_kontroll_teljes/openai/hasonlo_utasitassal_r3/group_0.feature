# Csoport: 0
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Input Field Names Visibility

  Background:
    Given the application is opened

  Scenario Outline: Check input field names visibility
    When <action1>
    Then <expected_result1>
    When <action2>
    Then <expected_result2>

  Examples:
    | action1                                                                                                                   | expected_result1                          | action2                                                                                                                  | expected_result2                          |
    | Start AOO Writer                                                                                                        | Start Successfully                        | Create a new field by "Create->Field->Others..."                                                                         | Field Names are no longer shown for Input Field |
    | Start AOO Writer                                                                                                        | Start Successfully                        | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button. | Field Names are no longer shown for Input Field |
