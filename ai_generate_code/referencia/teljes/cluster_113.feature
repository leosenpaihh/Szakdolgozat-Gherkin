# Cluster: 113
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 113

# Source: AOOTest-622_AutoText_-_Edit_autotext_entry_in_an_embedded_window.html
    Scenario: AOOTest-622 AutoText - Edit autotext entry in an embedded window
        Given Create a Text Document
        When Select menu Edit-)Auto Text... or press Ctrl+F3
        Then Auto Text dialog pops up
        When Select an Autotext Entry and Click “Auto Text-)Edit”
        Then 1. A new document with Auto text will be created in main window.

# Source: AOOTest-627_AutoText_-_Save_autotext_as_ODT.html
    Scenario: AOOTest-627 AutoText - Save autotext as ODT
        Given Create a Text Document
        When Select menu Edit-)Auto Text... or press Ctrl+F3
        Then Auto Text dialog pops up
        When Select an Autotext Entry and Click “Auto Text-)Edit”
        Then 1. A new document with Auto text will be created in main window.
        When Edit auto text ,such as insert some shape, graphic, ole,
        Then Save as dialog pops up
        When Input name and select odt type, ok, reopen the file
        Then Save successfully

# Source: AOOTest-626_AutoText_-_Save_autotext_as_DOC.html
    Scenario: AOOTest-626 AutoText - Save autotext as DOC
        Given Create a Text Document
        When Select menu Edit-)Auto Text... or press Ctrl+F3
        Then Auto Text dialog pops up
        When Select an Autotext Entry and Click “Auto Text-)Edit”
        Then 1. A new document with Auto text will be created in main window.
        When Edit auto text ,such as, insert some shape, graphic, ole,
        Then Save as dialog pops up
        When Input name and select doc type , OK, reopen the file
        Then Save successfully
