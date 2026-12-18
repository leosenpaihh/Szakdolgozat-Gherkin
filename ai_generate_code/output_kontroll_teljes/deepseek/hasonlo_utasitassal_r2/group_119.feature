# Csoport: 119
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word binary filter

  Background:
    Given AOO is opened

  Scenario Outline: Export and import of input fields with Microsoft Word binary filter
    When the user starts AOO Writer
    Then Writer starts successfully
    When the user creates a new field via "<field_creation>"
    Then the reference is inserted in frame successfully
    When the user saves as a .doc file, opens it and checks the input field in MS Office
    Then the input field is exported as "<exported_type>"
    When the user imports Microsoft Word FILLIN fields, saves as a .doc file and checks the input field in MS Office
    Then the fields are exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled

    Examples:
      | field_creation                                                                                                                                                                                                                                                                                                                                                          | exported_type                        |
      | Create->Field->Others...                                                                                                                                                                                                                                                                                                                                                 | Microsoft Word FORMTEXT fields       |
      | Create->Field->Others..., switch to Functions Tab, select "Input field" in the Type list area, type the text to display as a help tip when resting the mouse pointer over the field, click Insert button, click OK button                                                                                    | Microsoft Word FORMTEXT fields       |
