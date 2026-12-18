# Csoport: 119
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field in Microsoft Word

  Background:
    Given the user wants to enter special hidden characters in an Input Field

  Scenario: Test case AOOTest-2047
    When the user opens AOO
    Then AOO Writer should start successfully
    When the user creates a new field by "Create->Field->Others..."
    Then the reference should be inserted in Frame successfully
    When the user saves as .doc file, opens and checks input field in MS Office
    Then input Fields should be exported as Microsoft Word FORMTEXT fields
    When the user imports Microsoft Word FILLIN fields, saves as .doc file, opens and checks input field in MS Office
    Then these should be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

  Scenario: Test case AOOTest-2040
    When the user opens AOO
    Then AOO Writer should start successfully
    When the user creates a new field by "Create->Field->Others...", switches to Functions Tab, selects "Input field" in the Type list area, types the text that they want to display as a help tip when they rest the mouse pointer over the field, clicks Insert button, clicks OK button
    Then the reference should be inserted in Frame successfully
    When the user saves as .doc file, opens and checks input field in MS Office
    Then input Fields should be exported as Microsoft Word FORMTEXT fields
    When the user imports Microsoft Word FILLIN fields, saves as .doc file, opens and checks input field in MS Office
    Then these should be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled
