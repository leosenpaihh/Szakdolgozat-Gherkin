# Csoport: 119
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field in Microsoft Word

  Background:
    Given the user wants to enter special hidden characters for cursor traveling
    When the user opens AOO Writer

  Scenario Outline: Testing the input field export functionality
    Given <action>
    Then <result>

  Examples:
    | action                                                                                                                                                                                | result                                                                                                              |
    | Start AOO Writer                                                                                                                                                                    | Start Successfully.                                                                                               |
    | Create a new field by "Create->Field->Others...",                                                                                                                                   | The reference was inserted in Frame successfully                                                                       |
    | Save as .doc file, open and check input field in MS Office                                                                                                                       | In general Input Fields will be exported as Microsoft Word FORMTEXT fields.                                        |
    | When imported Microsoft Word FILLIN fields, save as .doc file, open and check input field in MS Office                                                                            | These will be exported as Microsoft Word FILLIN fields unless the Input Field's help text or tooltip text is filled. |
    
    | action                                                                                                                                                                                | result                                                                                                              |
    | Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field. Click Insert button. Click OK button. | The reference was inserted in Frame successfully                                                                       |
