# Csoport: 113
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: Auto Text management

Background:
Given a text document is created
And the Auto Text dialog is opened via Edit menu or Ctrl+F3
And an existing Auto Text entry is selected and edited

Scenario: Edit Auto Text entry in an embedded window
When I click Auto Text then Edit
Then a new document with the Auto Text is created in the main window

Scenario Outline: Save Auto Text as a specific file format
When I edit the Auto Text by inserting <content>
And I save the file as <format>
Then the file is saved successfully
And the file can be reopened

Examples:
| content             | format |
| shape, graphic, OLE | odt    |
| shape, graphic, OLE | doc    |
