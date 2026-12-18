# Cluster: 113
# AI: GEMINI
# Tesztesetek száma: 3

Feature: AutoText management and saving

  Background:
    Given a new text document is created
    And the Auto Text dialog is opened via Edit > Auto Text or Ctrl+F3
    And an Auto Text entry is selected
    When the user clicks Auto Text > Edit
    Then a new document with the selected Auto Text is opened in the main window

  Scenario: Edit an autotext entry in an embedded window
    Then the Auto Text entry is ready for editing

  Scenario Outline: Save autotext entry in different formats
    When the user edits the Auto Text with <content>
    And the user selects Save As
    And the user saves the file as <format>
    Then the file is saved successfully
    And the file can be reopened

    Examples:
      | content                      | format |
      | shape, graphic, or OLE object | odt    |
      | shape, graphic, or OLE object | doc    |