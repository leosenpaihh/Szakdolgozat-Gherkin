# Cluster: 0
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: Input Field Names Behavior

  Background:
    Given the user opens AOO

  Scenario: Field names for input fields are not shown
    When the user starts AOO Writer
    Then AOO Writer should start successfully
    When the user creates a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When the user checks the field name in the text area
    Then field names should no longer be shown for input fields

# Source: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: Input Field Field Names

  Background:
    Given the AOO application is open

  Scenario: Field names are not displayed for input fields
    When I create a new field using "Create->Field->Others..."
    And I switch to the Functions Tab
    And I select "Input field" in the Type list area
    And I type the text that I want to display as a help tip
    And I click the Insert button
    And I click the OK button
    Then the reference should be inserted in Frame successfully
    And I check the field name in the text area
    Then field names are no longer shown for input fields

