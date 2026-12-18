# Csoport: 0
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Field Names are no longer shown for Input Fields

  Scenario: User Variable Input Field - No Field Names for Input Fields
    Given AOO is opened
    When I start AOO Writer
    Then AOO Writer starts successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When I check the field name in the text area
    Then Field Names are no longer shown for Input Field

  Scenario: Text Input Field - No Field Names for Input Fields
    Given AOO is opened
    When I start AOO Writer
    Then AOO Writer starts successfully
    When I create a new field by "Create->Field->Others...", switch to Functions Tab, select "Input field" in the Type list area, type the text that I want to display as a help tip when I rest the mouse pointer over the field, click Insert button, and click OK button
    Then the reference is inserted in Frame successfully
    When I check the field name in the text area
    Then Field Names are no longer shown for Input Field
