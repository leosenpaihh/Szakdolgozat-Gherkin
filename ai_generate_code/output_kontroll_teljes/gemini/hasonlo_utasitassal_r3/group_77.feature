# Csoport: 77
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Selection of Input Fields

  Background:
    Given I have started AOO Writer successfully

  Scenario Outline: Verify text selection for different input fields
    Given I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in the frame successfully
    When I select the input field text
    Then the complete Input Field should be added to the text selection

    Examples:
      | FieldType           |
      | Text Input Field    |
      | User Variable Field |
