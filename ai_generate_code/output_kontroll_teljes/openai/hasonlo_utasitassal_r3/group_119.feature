# Csoport: 119
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Input Field Functionality in AOO Writer

  Background:
    Given the user wants to enter special hidden characters in an Input Field
    
  Scenario Outline: Creating and validating input fields in AOO Writer
    When the user starts AOO Writer
    Then it should start successfully
    And the user creates a new field by "<creation_steps>"
    Then the reference should be inserted in Frame successfully
    And the user saves the file as a .doc and checks the input field in MS Office
    Then in general Input Fields should be exported as Microsoft Word FORMTEXT fields
    And when imported Microsoft Word FILLIN fields, saves the file as a .doc and checks the input field in MS Office
    Then these should be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

  Examples:
    | creation_steps                                                                                                                     |
    | Create->Field->Others...,                                                                                                       |
    | Create->Field->Others..., Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button.|
