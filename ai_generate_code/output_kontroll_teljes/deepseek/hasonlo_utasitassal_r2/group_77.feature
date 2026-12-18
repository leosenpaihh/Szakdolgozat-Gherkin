# Csoport: 77
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Selection of Input Fields

  Background:
    Given AOO is started successfully

  Scenario Outline: Text selection inside input fields is possible
    Given AOO Writer is started
    When a new field is created by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When the input field text selection is selected
    Then the complete Input Field can be added to the text selection

    Examples:
      | testCase |
      | AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html |
      | AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html |
