# Csoport: 78
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

  Background:
    Given Open AOO

  Scenario Outline: Traveling between input fields using the keyboard
    When <action>
    Then <result>

  Examples:
    | action                                                                  | result                                               |
    | Start AOO Writer                                                       | Start Successfully.                                 |
    | Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions | The reference was inserted in Frame successfully   |
    | Insert two input fields                                                 | When traveling the complete content of the Input Field is selected |
    | Using the keyboard the CTRL-TAB-Key have to be used.                   | Insert a TAB character inside an Input Field       |

  Scenario Outline: Traveling between variable input fields using the keyboard
    When <action>
    Then <result>

  Examples:
    | action                                                                   | result                                               |
    | Start AOO Writer                                                        | Start Successfully.                                 |
    | Create a new field by "Create->Field->Others...",                       | The reference was inserted in Frame successfully    |
    | Insert two variable input fields                                         | When traveling the complete content of the Input Field is selected |
    | Using the keyboard the CTRL-TAB-Key have to be used.                   | Insert a TAB character inside an Input Field       |
