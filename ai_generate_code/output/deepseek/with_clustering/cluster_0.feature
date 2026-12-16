# Cluster: 0
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: No Field Names for Input Fields

  Background:
    Given AOO Writer is started successfully

  Scenario Outline: Field names are not shown for input fields
    When I create a new field by "Create->Field->Others..."
    And I <configure_field>
    Then The reference is inserted in Frame successfully
    And Field names are no longer shown for Input Field

    Examples:
      | configure_field                                                                                                                                                                                                                                                              |
      | leave the field settings as default                                                                                                                                                                                                                                          |
      | switch to Functions tab, select "Input field" in the Type list area, type the text to display as a help tip when resting the mouse pointer over the field, click Insert button, and click OK button                                                                         |