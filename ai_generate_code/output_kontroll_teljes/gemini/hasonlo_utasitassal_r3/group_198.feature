# Csoport: 198
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2017_Text_Input_Field-Enter_Leaving_Input_Fields.html
# Teszt: AOOTest-2043_User_Variable_Input_Field-Enter_Leaving_Input_Fields.html

Feature: Interaction with Input Fields in AOO Writer

  Background:
    Given I have started AOO Writer successfully

  Scenario Outline: Verify cursor traveling and visual feedback for input fields
    Given I create a new field via "Create->Field->Others..." and switch to "Functions" tab
    And I select "Input field" in the Type list area
    And I provide "<input_text>" and insert the field
    When I enter text in the field area
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind the Input Field to insert text
    And cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then a bounding rectangle is drawn around the Input Field to indicate focus

    Examples:
      | input_text |
      | Text Input Field |
      | User Variable Input Field |
