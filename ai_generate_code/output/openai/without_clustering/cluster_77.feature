# Cluster: 77
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
Feature: Text Input Field Selection

  Background:
    Given the user has opened AOO Writer

  Scenario: Selecting text inside an Input Field
    When the user creates a new field by "Create->Field->Others..."
    Then the reference should be inserted in the frame successfully
    When the user selects the input field text
    Then the complete Input Field should be added to the text selection

# Source: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
Feature: Selection of Input Fields in AOO Writer

  Background:
    Given Open AOO

  Scenario: Selecting input field text
    When I start AOO Writer
    Then I should start successfully
    And I create a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When I select the input field text selection
    Then the complete Input Field can be added to the text selection

