# Cluster: 127
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2041_Text_Input_Field-Edit_of_input_fields_in_read-only_mode.html
Feature: In-place editing of Input Fields is allowed when the document is in read-only mode

  Background:
    Given Start AOO Writer

  Scenario: Edit input fields in read-only mode
    Given Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button.
    And The reference was inserted in Frame successfully
    And Save as .odt file and change file property to read-only
    When Open the document is in read-only mode, Edit input fields
    Then Enable to edit of Input Fields in read-only mode
    And Also the field shadings for Input Fields are visible in read-only mode.

# Source: AOOTest-2046_User_Variable_Input_Field-Edit_of_input_fields_in_read-only_mode.html
Feature: Edit of input fields in read-only mode

Scenario: In-place editing of Input Fields is allowed when the document is in read-only mode
Given Start AOO Writer
When Create a new field by "Create->Field->Others..."
Then The reference was inserted in Frame successfully
And Save as .odt file and change file property to read-only
When Open the document is in read-only mode
And Edit input fields
Then Enable to edit of Input Fields in read-only mode
And The field shadings for Input Fields are visible in read-only mode

