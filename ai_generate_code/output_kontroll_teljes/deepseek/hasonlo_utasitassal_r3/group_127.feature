# Csoport: 127
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
# Teszt: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html

Feature: Editing of input fields in read-only mode

  Background:
    Given AOO Writer is started successfully

  Scenario: Edit input fields in read-only mode
    When the user creates a new input field via "Create->Field->Others..." and inserts it
    Then the reference is inserted in the document successfully
    When the user saves the document as an .odt file and changes the file property to read-only
    And the user opens the document in read-only mode
    And the user edits the input fields
    Then editing of input fields is enabled in read-only mode
    And the field shadings for input fields are visible in read-only mode

  Scenario: Edit user variable input fields in read-only mode
    When the user creates a new user variable field via "Create->Field->Others..." and inserts it
    Then the reference is inserted in the document successfully
    When the user saves the document as an .odt file and changes the file property to read-only
    And the user opens the document in read-only mode
    And the user edits the input fields
    Then editing of input fields is enabled in read-only mode
    And the field shadings for input fields are visible in read-only mode
