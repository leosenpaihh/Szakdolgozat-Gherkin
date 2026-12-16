# Cluster: 183
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 183

# Source: AOOTest-623_AutoText_-_Edit_self-defined_autotext_entry.html
    Scenario: AOOTest-623 AutoText - Edit self-defined autotext entry
        Given Create a Text Document
        When Select menu Edit-)Auto Text... or press Ctrl+F3
        When Click Path, add an user folder, OK
        When Click Category button ,input a name ,select the path you add, click New button
        When Click OK to close Category dialog and Auto Text dialog
        When Input some text, select them ,select menu Edit-)Auto Text... or press Ctrl+F3
        When Input a name ,select the category you added in step 4, click Auto Text button-)New
        When Select the entry and click Auto text button-)Edit
        Then 1. A new document with Auto text will be created in main window.
