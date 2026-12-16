# Cluster: 0
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2044_User_Variable_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: User variable input field field names

Scenario: Field names are no longer shown for input fields
Given I open AOO
When I start AOO Writer
Then Start Successfully
When I create a new field by "Create->Field->Others..."
Then The reference was inserted in Frame successfully
When I check Field name in text area
Then Field Names are no longer shown for Input Field

# Source: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html
Feature: No Field Names for Input Fields

  Scenario: Verify field names are not shown for input fields in AOO Writer
    Given Start AOO Writer
    Then Start Successfully
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then The reference was inserted in Frame successfully
    When Check Field name in text area
    Then Field Names are no longer shown for Input Field

