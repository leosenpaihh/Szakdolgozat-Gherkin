# Cluster: 0
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Field Names in Input Fields

  Background:
    Given I have started AOO Writer successfully

  Scenario Outline: Verify Field Names are not shown for Input Fields
    When I create a new field by "Create->Field->Others..."
    And I perform the additional actions <additional_steps>
    Then the reference should be inserted in the frame successfully
    And the Field name should not be shown in the text area

    Examples:
      | additional_steps                                                                                                                                                                                                                               |
      | None                                                                                                                                                                                                                                           |
      | Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip, click Insert button, and click OK button |