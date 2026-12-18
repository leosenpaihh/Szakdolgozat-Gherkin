# Cluster: 77
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
Feature: Text Input Field Selection

  Scenario: Any text selection inside an Input Fields is possible
    Given Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...",
    Then The reference was inserted in Frame successfully
    When When select the input field text selection
    Then The complete Input Field can be added to the text selection.

# Source: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
Feature: Selection of Input Fields

  Scenario: Any text selection inside an Input Field is possible
    Given Start AOO
    Then Start AOO Writer is successful
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    And When select the input field text selection
    Then The complete Input Field can be added to the text selection

