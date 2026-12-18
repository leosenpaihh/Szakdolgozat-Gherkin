# Cluster: 77
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
Feature: Selection of Input Fields

  Scenario: Any text selection inside an Input Fields is possible
    Given I start AOO Writer
    And the application starts successfully
    When I create a new field by "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    When I select the input field text
    Then the complete Input Field can be added to the text selection

# Source: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html
Feature: User Variable Input Field Selection

  Background:
    Given I start AOO Writer
    And AOO Writer started successfully

  Scenario: Selection of Input Fields
    Given I create a new field by navigating to Create, Field, Others
    And the reference was inserted in Frame successfully
    When I select the input field text
    Then the complete Input Field can be added to the text selection

