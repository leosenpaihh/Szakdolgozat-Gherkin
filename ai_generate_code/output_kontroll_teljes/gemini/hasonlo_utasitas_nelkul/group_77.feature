# Csoport: 77
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Selection of Input Fields

  Background:
    Given Open AOO
    And Start AOO Writer
    And Start Successfully

  Scenario: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields
    Given Create a new field by "Create->Field->Others..."
    And The reference was inserted in Frame successfully
    When select the input field text selection
    Then The complete Input Field can be added to the text selection

  Scenario: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields
    Given Create a new field by "Create->Field->Others..."
    And The reference was inserted in Frame successfully
    When select the input field text selection
    Then The complete Input Field can be added to the text selection
