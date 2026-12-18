# Csoport: 198
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Input Field Behavior

  Background:
    Given the user has opened AOO

  Scenario: Entering and leaving an Input Field with special characters for cursor traveling
    When the user starts AOO Writer
    Then the user should see "Start Successfully."
    When the user creates a new field by "Create->Field->Others..."
    And the user switches to Functions Tab
    And the user selects "Input field" in the Type list area
    And the user types the text that they want to display as a help tip
    And the user clicks the Insert button
    And the user clicks the OK button
    Then the reference should be inserted in Frame successfully
    When the user enters the text in the text area
    Then cursor traveling should be possible at the beginning of the Input Field
    When the user places the cursor right behind an Input Field
    Then the user should be able to insert text behind the Input Field
    When the user places the cursor at the end of the Input Field
    Then similar cursor traveling should be possible
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field should be indicated to the user by drawing a bounding rectangle around the Input Field

  Scenario: User variable input behavior with special characters for cursor traveling
    When the user starts AOO Writer
    Then the user should see "Start Successfully."
    When the user creates a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When the user enters the text in the text area
    Then cursor traveling should be possible at the beginning of the Input Field
    When the user places the cursor right behind an Input Field
    Then the user should be able to insert text behind the Input Field
    When the user places the cursor at the end of the Input Field
    Then similar cursor traveling should be possible
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field should be indicated to the user by drawing a bounding rectangle around the Input Field
