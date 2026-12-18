# Csoport: 198
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Enter and leave input fields

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Cursor traveling and visual indication when entering and leaving an input field
    When a new field is created by "Create->Field->Others...", switching to Functions Tab, selecting "<fieldType>" in the Type list area, typing the text to display as a help tip, clicking Insert button, and clicking OK button
    Then the reference is inserted in Frame successfully
    When text is entered in the text area
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    And similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field is indicated to the user by drawing a bounding rectangle around the Input Field

    Examples:
      | fieldType   |
      | Input field |
      | User Variable Input Field |
