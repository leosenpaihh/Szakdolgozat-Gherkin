# Csoport: 78
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
# Teszt: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html

Feature: Traveling between Input Fields

  Scenario: Traveling between text input fields using keyboard
    Given AOO is started
    When AOO Writer is started successfully
    And the Fields dialog is opened by Menu - Insert - Fields - Others on pane Functions
    Then the reference is inserted in Frame successfully
    When two input fields are inserted
    Then when traveling the complete content of the Input Field is selected
    When the Ctrl+Tab keys are used on the keyboard
    Then a TAB character is inserted inside an Input Field

  Scenario: Traveling between user variable input fields using keyboard
    Given AOO is started
    When AOO Writer is started successfully
    And a new field is created by Create->Field->Others...
    Then the reference is inserted in Frame successfully
    When two variable input fields are inserted
    Then when traveling the complete content of the Input Field is selected
    When the Ctrl+Tab keys are used on the keyboard
    Then a TAB character is inserted inside an Input Field
