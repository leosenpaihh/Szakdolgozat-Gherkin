# Cluster: 77
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Selection of Input Fields

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Verify text selection for different types of input fields
    Given a new field is created by "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    When I select the input field text
    Then the complete <FieldType> can be added to the text selection

    Examples:
      | FieldType           |
      | Text Input Field    |
      | User Variable Field |