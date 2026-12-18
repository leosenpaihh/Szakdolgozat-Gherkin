# Csoport: 0
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: AOO Writer Input Fields

  Background:
    Given the application AOO Writer is open
  
  Scenario Outline: Verify field names are not shown for input fields
    When <action>
    Then <expected_result>

    Examples:
      | action                                                                                                            | expected_result                                     |
      | Start AOO Writer                                                                                               | Start Successfully.                                |
      | Create a new field by "Create->Field->Others..."                                                              | The reference was inserted in Frame successfully    |
      | Check Field name in text area                                                                                 | Field Names are no longer shown for Input Field    |

      | action                                                                                                            | expected_result                                     |
      | Start AOO Writer                                                                                               | Start Successfully.                                |
      | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button. | The reference was inserted in Frame successfully    |
      | Check Field name in text area                                                                                 | Field Names are no longer shown for Input Field    |
