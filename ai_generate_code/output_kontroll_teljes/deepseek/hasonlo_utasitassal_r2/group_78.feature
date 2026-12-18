# Csoport: 78
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between input fields using keyboard

  Background:
    Given AOO is started
    And AOO Writer is started successfully
    And the Fields dialog is opened via Menu - Insert - Fields - Others on pane Functions
    And a reference is inserted in Frame successfully

  Scenario: Traveling between text input fields using TAB and SHIFT-TAB
    Given two input fields are inserted
    When traveling between input fields using the TAB key or SHIFT-TAB key
    Then the complete content of the Input Field is selected
    When using the keyboard the CTRL-TAB key is pressed
    Then a TAB character is inserted inside an Input Field

  Scenario: Traveling between user variable input fields using TAB and SHIFT-TAB
    Given a new field is created via Create->Field->Others...
    And the reference is inserted in Frame successfully
    And two variable input fields are inserted
    When traveling between input fields using the TAB key or SHIFT-TAB key
    Then the complete content of the Input Field is selected
    When using the keyboard the CTRL-TAB key is pressed
    Then a TAB character is inserted inside an Input Field
