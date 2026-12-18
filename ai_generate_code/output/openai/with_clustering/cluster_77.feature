# Cluster: 77
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Selection of Input Fields in AOO Writer

  Background:
    Given I open AOO Writer

  Scenario Outline: Selecting text inside input fields
    When I start AOO Writer
    Then I start successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference is inserted in Frame successfully
    When I select the input field text selection
    Then the complete Input Field can be added to the text selection

  Examples:
    | Test Case ID                   |
    | AOOTest-2045_Text_Input_Field  |
    | AOOTest-2025_User_Variable_Input_Field |