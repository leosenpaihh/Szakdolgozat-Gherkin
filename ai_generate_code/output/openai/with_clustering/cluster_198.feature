# Cluster: 198
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Input Field Behavior in AOO

  Background:
    Given the user has opened AOO Writer
    
  Scenario Outline: Entering and leaving an Input Field
    When the user creates a new field by "<Create Steps>"
    Then the reference is inserted in Frame successfully
    And the user enters the text "<Text Input>"
    Then cursor traveling is possible at the beginning of the Input Field
    And the cursor can be placed right behind an Input Field and text can be inserted behind the Input Field
    And similar cursor traveling is possible at the end of the Input Field
    When the cursor is inside the Input Field
    Then entering and leaving an Input Field will be indicated to the user by drawing a bounding rectangle around the Input Field

  Examples:
    | Create Steps                                                      | Text Input |
    | Create->Field->Others..., Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button. | text\xa0   |
    | Create->Field->Others...,                                       | text\xa0   |