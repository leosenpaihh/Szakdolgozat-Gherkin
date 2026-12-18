# Csoport: 119
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word binary filter

  Background:
    Given Open AOO

  Scenario Outline: Export and import Input Fields with Microsoft Word binary filter
    When Start AOO Writer
    Then Start Successfully
    And Create a new field by "Create->Field->Others...", <field_details>
    Then The reference was inserted in Frame successfully
    And Save as .doc file, open and check input field in MS Office
    Then In general Input Fields will be exported as Microsoft Word FORMTEXT fields
    And When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office
    Then these will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

    Examples:
      | field_details |
      |  |
      | Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button. |
