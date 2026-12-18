# Csoport: 0
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Field Names are no longer shown for Input Fields

  Background:
    Given Start AOO Writer
    Then Start Successfully

  Scenario: AOOTest-2044 User Variable Input Field - No Field Names for Input Fields
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    And Check Field name in text area
    Then Field Names are no longer shown for Input Field

  Scenario: AOOTest-2026 Text Input Field - No Field Names for Input Fields
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then The reference was inserted in Frame successfully
    And Check Field name in text area
    Then Field Names are no longer shown for Input Field
