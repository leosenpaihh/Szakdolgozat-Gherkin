# Csoport: 113
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: Edit and save AutoText entries

Background:
Given a new text document is created
And the Auto Text dialog is opened by selecting "Edit > Auto Text" or pressing Ctrl+F3
And an existing AutoText entry is selected
When "Auto Text > Edit" is clicked
Then a new document with the selected Auto text is created in the main window

Scenario Outline: Edit and save AutoText entry in different formats
When the user edits the Auto text by inserting "<content_type>"
And the user saves the file as "<file_format>"
Then the file is saved successfully
And the file can be reopened

Examples:
| content_type | file_format |
| shape, graphic, OLE | odt |
| shape, graphic, OLE | doc |

Scenario: Edit AutoText entry without saving
Then the Auto text entry is editable in the main window
