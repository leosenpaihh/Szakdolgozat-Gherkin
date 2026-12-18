# Cluster: 183
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 183
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-623_AutoText_-_Edit_self-defined_autotext_entry.html
Feature: Auto Text Entry Management

  Background:
    Given a text document is created

  Scenario: Edit self-defined auto text entry
    When the user selects menu "Edit" and then "Auto Text..." or presses "Ctrl+F3"
    Then the Auto Text dialog pops up
    When the user clicks "Path", adds a user folder, and clicks "OK"
    Then the path is added
    When the user clicks the "Category" button, inputs a name, selects the path added, and clicks the "New" button
    Then a category is created and the user clicks "OK" to close the Category dialog
    When the user clicks "OK" to close the Category dialog and the Auto Text dialog
    When the user inputs some text, selects it, and selects menu "Edit" and then "Auto Text..." or presses "Ctrl+F3"
    Then the Auto Text dialog pops up
    When the user inputs a name, selects the category added in the previous step, and clicks "Auto Text" button and then "New"
    Then a user-defined auto text entry is created
    When the user selects the entry and clicks "Auto Text" button and then "Edit"
    Then a new document with the Auto Text will be created in the main window

