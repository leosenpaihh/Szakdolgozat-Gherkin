# Csoport: 113
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
# Teszt: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
# Teszt: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html

Feature: Auto Text management in text documents

Background:
Given I have created a text document
And I select menu Edit, Auto Text or press Ctrl+F3
Then the Auto Text dialog pops up

Scenario: Edit autotext entry in an embedded window
When I select an Autotext Entry and click Auto Text, Edit
Then a new document with Auto text is created in the main window

Scenario: Save autotext as ODT
When I select an Autotext Entry and click Auto Text, Edit
And I edit the auto text by inserting a shape, graphic, or ole
And I save the document
Then the Save as dialog pops up
When I input a name and select odt type
And I click OK and reopen the file
Then the file is saved successfully

Scenario: Save autotext as DOC
When I select an Autotext Entry and click Auto Text, Edit
And I edit the auto text by inserting a shape, graphic, or ole
And I save the document
Then the Save as dialog pops up
When I input a name and select doc type
And I click OK and reopen the file
Then the file is saved successfully
