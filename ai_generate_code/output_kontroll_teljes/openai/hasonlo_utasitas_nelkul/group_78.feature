# Csoport: 78
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

  Background:
    Given Open AOO

  Scenario: Traveling between standard input fields
    When Start AOO Writer
    Then Start Successfully
    When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then The reference was inserted in Frame successfully
    When Insert two input fields
    Then When traveling the complete content of the Input Field is selected
    When Using the keyboard the CTRL-TAB-Key have to be used
    Then Insert a TAB character inside an Input Field

  Scenario: Traveling between variable input fields
    When Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Insert two variable input fields
    Then When traveling the complete content of the Input Field is selected
    When Using the keyboard the CTRL-TAB-Key have to be used
    Then Insert a TAB character inside an Input Field
