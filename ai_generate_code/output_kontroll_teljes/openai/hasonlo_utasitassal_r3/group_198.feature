# Csoport: 198
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Behavior

  Background:
    Given the application is open

  Scenario Outline: Entering and leaving an input field
    When the user starts AOO Writer
    Then the application should start successfully
    When the user creates a new field by selecting "Create->Field->Others..."
    Then the reference should be inserted in the frame successfully
    When the user enters the text "<text>" in the text area
    Then cursor traveling should be possible at the beginning of the input field
    And the cursor can be placed right behind the input field and text can be inserted behind the input field
    Then similar cursor traveling should be possible at the end of the input field
    When the cursor is inside the input field
    Then entering and leaving an input field should be indicated to the user by drawing a bounding rectangle around the input field

  Examples:
    | text     |
    | hidden   |
    | visible  |
