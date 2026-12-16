# Cluster: 0
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: User Variable Input Field - No Field Names for Input Fields

  Scenario: Verify Field Names are no longer shown for Input Fields
    Given I have started AOO Writer successfully
    When I create a new field by navigating to "Create->Field->Others..."
    Then the reference is inserted in the frame successfully
    And the field name is not shown in the text area

# Source: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: AOOTest-2026 Text Input Field No Field Names for Input Fields

  Scenario: Field Names are no longer shown for Input Fields
    Given Start AOO Writer
    When I create a new field by "Create->Field->Others..."
    And I switch to the Functions Tab
    And I select "Input field" in the Type list area
    And I type the text for the help tip
    And I click the Insert button
    And I click the OK button
    Then the reference should be inserted in the Frame successfully
    And Field Names should not be shown for the Input Field in the text area

