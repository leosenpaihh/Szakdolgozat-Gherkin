# Cluster: 0
# AI: OPENAI
# Tesztesetek száma: 2

Feature: AOO Input Field Behavior

  Background:
    Given Open AOO

  Scenario Outline: Checking Field Names in Input Fields
    When <action>
    Then <result>

    Examples:
      | action                                                                                                                         | result                                           |
      | Start AOO Writer                                                                                                              | Start Successfully.                             |
      | Create a new field by "Create->Field->Others...",                                                                           | The reference was inserted in Frame successfully |
      | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button. | The reference was inserted in Frame successfully |
      | Check Field name in text area                                                                                                  | Field Names are no longer shown for Input Field  |