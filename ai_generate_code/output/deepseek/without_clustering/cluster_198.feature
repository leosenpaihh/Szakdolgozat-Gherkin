# Cluster: 198
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
Feature: AOOTest-2017 Text Input Field Enter Leaving Input Fields

  Scenario: Enter and leave an Input Field with special hidden characters
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button.
    Then The reference was inserted in Frame successfully
    When Enter the text in the text area,
    Then Cursor traveling is possible at the beginning of the Input Field.
    When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field.
    Then Similar cursor traveling is possible at the end of the Input Field.
    When When the cursor is inside the Input Field.
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

# Source: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html
Feature: AOOTest-2043 User Variable Input Field Enter Leaving Input Fields

  Scenario: Enter and leave input field with special hidden characters
    Given Open AOO
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Enter the text\xa0 in the text area
    Then Cursor traveling is possible at the beginning of the Input Field
    When The cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    Then Similar cursor traveling is possible at the end of the Input Field
    When When the cursor is inside the Input Field
    Then Entering and Leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

