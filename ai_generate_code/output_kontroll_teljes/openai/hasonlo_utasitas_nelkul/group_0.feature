# Csoport: 0
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Input Field Names Visibility

  Background:
    Given the AOO application is open

  Scenario: Field Names are no longer shown for Input Fields - Test Case 1
    When I start AOO Writer
    Then I should start successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I check Field name in text area
    Then Field Names are no longer shown for Input Field

  Scenario: Field Names are no longer shown for Input Fields - Test Case 2
    When I start AOO Writer
    Then I should start successfully
    When I create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then the reference should be inserted in Frame successfully
    When I check Field name in text area
    Then Field Names are no longer shown for Input Field
