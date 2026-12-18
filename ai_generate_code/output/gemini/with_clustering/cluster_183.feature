# Cluster: 183
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 183
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-623_AutoText_-_Edit_self-defined_autotext_entry.html
Feature: Edit self-defined autotext entry

  Scenario: Edit a user-defined autotext entry
    Given a new text document is created
    When the user selects the menu "Edit > Auto Text..."
    And the user adds a new user folder path and clicks "OK"
    And the user creates a new category within the added path
    And the user closes the Category and Auto Text dialogs
    And the user inputs text and selects it
    And the user opens the "Auto Text" dialog
    And the user creates a new auto text entry using the previously created category
    And the user selects the created entry
    And the user clicks the "Auto Text" button and selects "Edit"
    Then a new document containing the auto text content is displayed in the main window

