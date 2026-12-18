# Csoport: 198
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Cursor Behavior

  Background: 
    Given the user is in AOO Writer

  Scenario Outline: User interacts with an Input Field
    When <action>
    Then <expected_result>

    Examples: 
      | action                                                                                                                          | expected_result                                                                                                               |
      | Start AOO Writer                                                                                                               | Start Successfully.                                                                                                          |
      | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button. | The reference was inserted in Frame successfully.                                                                             |
      | Enter the text in the text area                                                                                                 | Cursor traveling is possible at the beginning of the Input Field.                                                             |
      | The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field.                            | Similar cursor traveling is possible at the end of the Input Field.                                                          |
      | When the cursor is inside the Input Field.                                                                                      | Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field.    |
