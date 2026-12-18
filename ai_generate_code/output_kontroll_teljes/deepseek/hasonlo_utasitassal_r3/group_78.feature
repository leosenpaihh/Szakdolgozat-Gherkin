# Csoport: 78
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

  Scenario Outline: Traveling from one Input Field to the next or previous one with the keyboard
    Given AOO Writer is started successfully
    And the Fields dialog is opened by Menu - Insert - Fields - Others on pane Functions
    And the reference is inserted in Frame successfully
    And two <fieldType> input fields are inserted
    When traveling to the next or previous Input Field with TAB-Key respectively SHIFT-TAB-Key
    Then the complete content of the Input Field is selected
    When using the keyboard the CTRL-TAB-Key
    Then a TAB character is inserted inside an Input Field

    Examples:
      | fieldType             |
      | Input Fields          |
      | User Variable Input   |
