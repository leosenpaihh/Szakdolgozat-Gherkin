# Cluster: 113
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
Feature: Edit AutoText entry in an embedded window

Scenario: Edit an AutoText entry from the AutoText dialog
  Given a Text Document is created
  When the user selects menu Edit->Auto Text... or presses Ctrl+F3
  Then the Auto Text dialog pops up
  When the user selects an Autotext Entry and clicks "Auto Text->Edit"
  Then a new document with Auto text is created in the main window

# Source: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
Feature: AutoText - Save autotext as ODT

Scenario: Save autotext as ODT
  Given Create a Text Document
  When Select menu Edit-)Auto Text... or press Ctrl+F3
  Then Auto Text dialog pops up
  When Select an Autotext Entry and Click "Auto Text-)Edit"
  Then 1. A new document with Auto text will be created in main window.
  When Edit auto text, such as insert some shape, graphic, ole,
  Then Save as dialog pops up
  When Input name and select odt type, ok, reopen the file
  Then Save successfully

# Source: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
Feature: AutoText - Save autotext as DOC

  Scenario: Save autotext as DOC
    Given a new Text Document is created
    When the user selects menu Edit -> Auto Text... or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks "Auto Text -> Edit"
    Then a new document with Auto text is created in the main window
    When the user edits auto text such as inserting some shape, graphic, or OLE
    Then the Save as dialog pops up
    When the user inputs a name, selects DOC type, and clicks OK
    Then the file is saved successfully
    When the user reopens the file
    Then the file opens successfully

