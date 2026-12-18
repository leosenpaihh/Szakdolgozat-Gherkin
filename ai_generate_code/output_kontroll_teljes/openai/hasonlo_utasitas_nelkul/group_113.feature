# Csoport: 113
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: AutoText Management

  Background:
    Given a Text Document is created

  Scenario: Edit AutoText Entry in an Embedded Window
    When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
    Then a new document with Auto Text will be created in the main window

  Scenario: Save AutoText as ODT
    When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
    Then a new document with Auto Text will be created in the main window
    When the user edits the auto text, such as inserting some shape, graphic, OLE
    Then the Save as dialog pops up
    When the user inputs a name and selects ODT type and clicks OK
    Then the file saves successfully

  Scenario: Save AutoText as DOC
    When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
    Then a new document with Auto Text will be created in the main window
    When the user edits the auto text, such as inserting some shape, graphic, OLE
    Then the Save as dialog pops up
    When the user inputs a name and selects DOC type and clicks OK
    Then the file saves successfully
