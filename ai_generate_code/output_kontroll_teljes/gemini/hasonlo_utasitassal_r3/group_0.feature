# Csoport: 0
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: User Variable and Text Input Fields

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Verify field names are not shown for input fields
    When I create a new field via "Create->Field->Others..." using <field_type>
    Then the reference should be inserted in the frame successfully
    And the field name should not be shown in the text area

    Examples:
      | field_type             |
      | User Variable          |
      | Input field with text  |
