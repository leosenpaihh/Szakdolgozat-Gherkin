# Csoport: 113
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: AutoText editing and saving

  Scenario: Edit an AutoText entry in an embedded window
    Given a Text Document is created
    When the user selects menu Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks Auto Text - Edit
    Then a new document with Auto text is created in the main window

  Scenario Outline: Save an edited AutoText entry as a file
    Given a Text Document is created
    When the user selects menu Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks Auto Text - Edit
    Then a new document with Auto text is created in the main window
    When the user edits the auto text by inserting some shape, graphic, or ole
    Then the Save as dialog pops up
    When the user inputs a name, selects <filetype> type, clicks OK, and reopens the file
    Then the file is saved successfully
    And the reopened file content is correct

    Examples:
      | filetype |
      | odt      |
      | doc      |
