# Csoport: 198
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Enter and Leave Behavior

  Background:
    Given AOO is open

  Scenario: Insert and navigate text input field in AOO Writer
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then The reference was inserted in Frame successfully
    When Enter the text in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    Then Similar cursor traveling is possible at the end of the Input Field
    When The cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

  Scenario: Insert user variable input field in AOO Writer
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Enter the text in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    Then Similar cursor traveling is possible at the end of the Input Field
    When The cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field
