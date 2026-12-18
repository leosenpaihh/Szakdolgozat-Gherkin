# Csoport: 0
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Field Names Visibility

  Background: 
    Given the application "AOO" is opened

  Scenario: Field Names are not shown for Input Fields in AOOTest-2044
    When I start AOO Writer
    Then it should start successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I check the Field name in the text area
    Then Field Names are no longer shown for Input Field

  Scenario: Field Names are not shown for Input Fields in AOOTest-2026
    When I start AOO Writer
    Then it should start successfully
    When I create a new field by "Create->Field->Others...", switch to Functions Tab, select "Input field" in the Type list area, type the text that I want to display as a help tip when I rest the mouse pointer over the field, click Insert button, and click OK button
    Then the reference should be inserted in Frame successfully
    When I check the Field name in the text area
    Then Field Names are no longer shown for Input Field
