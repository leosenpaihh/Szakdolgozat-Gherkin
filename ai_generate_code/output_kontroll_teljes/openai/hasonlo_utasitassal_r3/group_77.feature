# Csoport: 77
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-2045_Text_Input_Field-Selection_of_Input_Fields.html
# Teszt: AOOTest-2025_User_Variable_Input_Field-Selection_of_Input_Fields.html

Feature: Text Selection in Input Fields

  Background: 
    Given I open AOO Writer

  Scenario Outline: Selecting text inside input fields
    When I "<action>"
    Then "<result>"

    Examples:
      | action                                          | result                                            |
      | Start AOO Writer                               | Start Successfully.                               |
      | Create a new field by "Create->Field->Others..." | The reference was inserted in Frame successfully |
      | select the input field text selection          | The complete Input Field can be added to the text selection. |
