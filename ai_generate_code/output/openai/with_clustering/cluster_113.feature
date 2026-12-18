# Cluster: 113
# AI: OPENAI
# Tesztesetek száma: 3

Feature: AutoText Management

  Background:
    Given a Text Document is created

  Scenario Outline: Edit and Save AutoText
    When the user selects menu Edit->Auto Text or presses Ctrl+F3
    Then the Auto Text dialog pops up
    When the user selects an Autotext Entry and clicks "Auto Text->Edit"
    Then a new document with Auto text will be created in the main window
    When the user edits the auto text by inserting <content>
    Then the Save as dialog pops up
    When the user inputs <name> and selects <file_type>
    Then the file is saved successfully

    Examples:
      | content                             | name      | file_type |
      | some shape, graphic, ole           | filename1 | odt       |
      | some shape, graphic, ole           | filename2 | doc       |