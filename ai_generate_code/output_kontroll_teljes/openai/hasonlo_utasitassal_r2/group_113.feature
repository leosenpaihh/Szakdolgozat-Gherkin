# Csoport: 113
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: AutoText Entry Management

  Background: 
    Given I have created a Text Document
    And I select menu Edit- Auto Text... or press Ctrl+F3

  Scenario Outline: Edit and Save AutoText Entry
    When I select an AutoText Entry and click “Auto Text- Edit”
    Then a new document with AutoText will be created in the main window
    And I edit the AutoText entry with "<edit_content>"
    And I save the document as "<file_type>"
    Then the document is saved successfully

    Examples:
      | edit_content                                 | file_type |
      | insert some shape, graphic, ole,            | odt       |
      | insert some shape, graphic, ole,            | doc       |
