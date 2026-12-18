# Cluster: 77
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Selection of Input Fields

  Scenario: Select text inside an input field in AOO Writer
    Given AOO is opened
    When I start AOO Writer
    Then AOO Writer starts successfully
    When I create a new field via "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    When I select the input field text selection
    Then the complete input field can be added to the text selection