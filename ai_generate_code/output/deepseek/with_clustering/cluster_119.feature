# Cluster: 119
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Text Input Field Microsoft Word binary filter

  Background:
    Given Open AOO
    And Start AOO Writer
    Then Start Successfully

  Scenario: Export Input Field as FORMTEXT and FILLIN fields in Microsoft Word
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Save as .doc file, open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields
    When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

  Scenario: Export Input Field with help tip as FORMTEXT and FILLIN fields in Microsoft Word
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then The reference was inserted in Frame successfully
    When Save as .doc file, open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields
    When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled