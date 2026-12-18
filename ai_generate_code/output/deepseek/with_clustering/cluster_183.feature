# Cluster: 183
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 183
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-623_AutoText_-_Edit_self-defined_autotext_entry.html
Feature: AutoText - Edit self-defined autotext entry

  Scenario: Edit self-defined autotext entry
    Given Create a Text Document
    When Select menu Edit-Auto Text... or press Ctrl+F3
    Then Auto Text dialog pops up
    When Click Path, add an user folder, OK
    Then The path is added
    When Click Category button, input a name, select the path you add, click New button
    Then A category is created, click ok to close Category dialog
    When Click OK to close Category dialog and Auto Text dialog
    When Input some text, select them, select menu Edit-Auto Text... or press Ctrl+F3
    Then Auto Text dialog pops up
    When Input a name, select the category you added in step 4, click Auto Text button-New
    Then User-defined auto text entry is created
    When Select the entry and click Auto text button-Edit
    Then A new document with Auto text will be created in main window

