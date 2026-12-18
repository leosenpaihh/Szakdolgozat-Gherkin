# Cluster: 119
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
Feature: Input Field Microsoft Word binary filter

  Scenario: Export and import input fields with Microsoft Word binary filter
    Given Start AOO Writer
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...",
    Then The reference was inserted in Frame successfully
    When Save as .doc file ,open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields.
    When When  imported Microsoft Word FILLIN fields, save as .doc file , open and check input field in MS Office
    Then these will be  exported as Microsoft Word FILLIN fields unless the Input Field's help  text or tooltip text is filled.

# Source: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
Feature: Text Input Field Microsoft Word binary filter

  Scenario: Insert and export input field to Microsoft Word binary format
    Given Start AOO
    Then Start Successfully.
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button.
    Then The reference was inserted in Frame successfully
    When Save as .doc file, open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields.
    When When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled.

