# Cluster: 113
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
Feature: Edit autotext entry in an embedded window

  Scenario: Edit an existing Auto Text entry
    Given a text document is created
    When the user selects the menu Edit then Auto Text or presses Ctrl+F3
    Then the Auto Text dialog appears
    When the user selects an existing Auto Text entry
    And the user clicks Auto Text then Edit
    Then a new document with the selected Auto Text is opened in the main window

# Source: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
Feature: Save autotext as ODT

  Scenario: Save an edited autotext entry as an ODT file
    Given I have created a Text Document
    When I select the menu Edit then Auto Text or press Ctrl+F3
    Then the Auto Text dialog should pop up
    When I select an Autotext entry
    And I click Auto Text then Edit
    Then a new document with the Auto text should be created in the main window
    When I edit the auto text by inserting a shape, graphic, or OLE object
    And I save the document
    Then the Save as dialog should pop up
    When I input a file name and select ODT type
    And I click OK
    And I reopen the file
    Then the file should be saved successfully

# Source: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
Feature: AutoText Save as DOC

Scenario: Save autotext as a DOC file
Given I have created a Text Document
When I select menu Edit then Auto Text or press Ctrl+F3
Then the Auto Text dialog pops up
And I select an Autotext Entry
And I click Auto Text then Edit
Then a new document with Auto text is created in the main window
When I edit the auto text by inserting a shape, graphic, or OLE object
And I save the file
Then the Save as dialog pops up
When I input a name and select the DOC type
And I click OK
And I reopen the file
Then the file is saved successfully

