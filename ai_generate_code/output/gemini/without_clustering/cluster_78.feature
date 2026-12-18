# Cluster: 78
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2024_Text_Input_Field-Traveling_between_Input_Fields.html
Feature: Traveling between Input Fields

  Background:
    Given Start AOO Writer
    Then Start Successfully

  Scenario: Traveling between Input Fields via keyboard
    Given Open the Fields dialog by (Menu - Insert - Fields - Others) on pane Functions
    Then The reference was inserted in Frame successfully
    When Insert two input fields
    Then When traveling the complete content of the Input Field is selected
    And Using the keyboard the TAB-Key is used to move to the next Input Field
    And Using the keyboard the SHIFT-TAB-Key is used to move to the previous Input Field
    But Using the keyboard the CTRL-TAB-Key have to be used to Insert a TAB character inside an Input Field

# Source: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields.html
Feature: AOOTest-2042_User_Variable_Input_Field-Traveling_between_Input_Fields

  Scenario: Traveling between Input Fields with the keyboard
    Given Open AOO
    And Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    And Insert two variable input fields
    When Traveling the complete content of the Input Field is selected
    And Using the keyboard the CTRL-TAB-Key have to be used
    Then Insert a TAB character inside an Input Field

