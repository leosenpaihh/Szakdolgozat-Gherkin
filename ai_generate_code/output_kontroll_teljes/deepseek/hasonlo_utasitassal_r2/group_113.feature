# Csoport: 113
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: AutoText

  Background:
    Given a Text Document is created

  Scenario: Edit an AutoText entry in an embedded window
    When the user selects the menu Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks Auto Text - Edit
    Then a new document with AutoText is created in the main window

  Scenario Outline: Save an AutoText as <filetype>
    When the user selects the menu Edit - Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks Auto Text - Edit
    Then a new document with AutoText is created in the main window
    When the user edits the AutoText by inserting a shape, graphic, or OLE object
    Then the Save As dialog pops up
    When the user enters a name and selects <filetype> type and clicks OK
    And the user reopens the file
    Then the file is saved successfully

    Examples:
      | filetype |
      | odt      |
      | doc      |
