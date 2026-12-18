# Cluster: 113
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
Feature: Edit AutoText Entry in an Embedded Window

Background:
  Given I have created a Text Document

Scenario: Edit an AutoText entry
  When I select menu Edit -> Auto Text... or press Ctrl+F3
  Then the Auto Text dialog pops up
  When I select an AutoText Entry and click "Auto Text -> Edit"
  Then a new document with AutoText will be created in the main window
  And I mark this task as manual with importance

# Source: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
Feature: Save AutoText as ODT

  Background: 
    Given a text document is created 

  Scenario: Saving AutoText as ODT
    When the user selects the menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an AutoText entry and clicks “Auto Text -> Edit”
    Then a new document with AutoText will be created in the main window
    When the user edits the AutoText, such as inserting some shape, graphic, or OLE
    Then the save as dialog pops up
    When the user inputs a name and selects ODT type and clicks ok
    Then the file is saved successfully
    When the user reopens the file
    Then the file is displayed correctly

# Source: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
Feature: Auto Text Saving Functionality

  Background:
    Given a user has created a text document

  Scenario: Save autotext as DOC
    When the user selects the menu Edit -> Auto Text or presses Ctrl+F3
    Then the Auto Text dialog should pop up
    When the user selects an autotext entry and clicks "Auto Text -> Edit"
    Then a new document with Auto Text should be created in the main window
    When the user edits the Auto Text by inserting some shape, graphic, or OLE
    Then the Save As dialog should pop up
    When the user inputs a name and selects the DOC type and clicks OK
    Then the file should save successfully
    When the user reopens the file
    Then the file should be accessible with the saved Auto Text

