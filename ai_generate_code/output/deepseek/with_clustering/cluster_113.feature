# Cluster: 113
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: AutoText Editing and Saving

Background:
Given a text document is created

Scenario: Edit an autotext entry in an embedded window
When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
Then the Auto Text dialog pops up
When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
Then a new document with Auto text is created in the main window

Scenario Outline: Save autotext as a file format
When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
Then the Auto Text dialog pops up
When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
Then a new document with Auto text is created in the main window
When the user edits the auto text by inserting some <content>
Then a Save as dialog pops up
When the user inputs a name and selects <file_type>, then clicks OK and reopens the file
Then the file is saved successfully

Examples:
| content              | file_type |
| shape, graphic, ole | odt type  |
| shape, graphic, ole | doc type  |