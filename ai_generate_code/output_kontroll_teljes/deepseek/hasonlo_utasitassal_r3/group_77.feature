# Csoport: 77
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Selection of Input Fields in Apache OpenOffice Writer

  Scenario Outline: Select text inside an input field
    Given AOO Writer is started successfully
    And a new field is created via "Create->Field->Others..." so the reference is inserted in the frame successfully
    When the input field text is selected
    Then the complete input field can be added to the text selection

    Examples:
      | fieldType          |
      | Text Input Field   |
      | User Variable      |
