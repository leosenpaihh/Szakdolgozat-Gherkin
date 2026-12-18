# Cluster: 78
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Traveling between Input Fields

  Scenario Outline: Navigate between input fields using keyboard
    Given AOO Writer is started successfully
    And the Fields dialog is opened via Menu - Insert - Fields - Others on pane Functions
    And the reference is inserted in Frame successfully
    And two <fieldType> input fields are inserted
    When traveling between input fields using the keyboard
    Then the complete content of the Input Field is selected
    And using CTRL-TAB inserts a TAB character inside an Input Field

    Examples:
      | fieldType              |
      | text                   |
      | user variable          |