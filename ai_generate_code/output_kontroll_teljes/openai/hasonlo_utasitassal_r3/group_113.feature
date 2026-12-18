# Csoport: 113
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: AutoText Management

  Background:
    Given a text document is created

  Scenario Outline: Edit AutoText entry in an embedded window
    When the user selects the menu Edit -> Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText Entry and clicks "Auto Text - Edit"
    Then a new document with AutoText will be created in the main window

  Scenario: Save AutoText as ODT
    When the user selects the menu Edit -> Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText Entry and clicks "Auto Text - Edit"
    Then a new document with AutoText will be created in the main window
    When the user edits the AutoText, such as inserting some shape, graphic, or OLE
    Then the Save as dialog pops up
    When the user inputs a name and selects ODT type, then clicks OK
    Then the file is saved successfully

  Scenario: Save AutoText as DOC
    When the user selects the menu Edit -> Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText Entry and clicks "Auto Text - Edit"
    Then a new document with AutoText will be created in the main window
    When the user edits the AutoText, such as inserting some shape, graphic, or OLE
    Then the Save as dialog pops up
    When the user inputs a name and selects DOC type, then clicks OK
    Then the file is saved successfully
