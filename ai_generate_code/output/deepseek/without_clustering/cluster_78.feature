# Cluster: 78
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
Feature: Traveling between Input Fields

Scenario: Traveling from one Input Field to the next respectively previous one with the keyboard is possible via TAB-Key respectively via SHIFT-TAB-Key.
  Given Start AOO Writer
  Then Start Successfully.
  When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
  Then The reference was inserted in Frame successfully
  When Insert two input fields
  Then When traveling the complete content of the Input Field is selected
  When Using the keyboard the CTRL-TAB-Key have to be used.
  Then Insert a TAB character inside an Input Field

# Source: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html
Feature: User Variable Input Field - Traveling between Input Fields

  Scenario: Traveling from one Input Field to the next and previous one with the keyboard
    Given Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...",
    Then The reference was inserted in Frame successfully
    When Insert two variable input fields
    Then When traveling the complete content of the Input Field is selected
    When Using the keyboard the CTRL-TAB-Key have to be used.
    Then Insert a TAB character inside an Input Field

