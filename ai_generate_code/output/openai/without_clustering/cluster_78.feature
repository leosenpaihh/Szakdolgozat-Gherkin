# Cluster: 78
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
Feature: Traveling between Input Fields

  Background:
    Given Start AOO Writer
    Then Start Successfully

  Scenario: Open Fields dialog and insert input fields
    When Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then The reference was inserted in Frame successfully
    When Insert two input fields
    Then When traveling the complete content of the Input Field is selected

  Scenario: Use keyboard to travel between input fields
    When Using the keyboard the CTRL-TAB-Key have to be used
    Then Insert a TAB character inside an Input Field

# Source: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html
Feature: Traveling between Input Fields

  Background:
    Given Start AOO Writer
    Then Start Successfully
    And Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    And Insert two variable input fields

  Scenario: Traveling between input fields using the keyboard
    When traveling the complete content of the Input Field is selected
    And Using the keyboard the CTRL-TAB-Key have to be used
    Then Insert a TAB character inside an Input Field

