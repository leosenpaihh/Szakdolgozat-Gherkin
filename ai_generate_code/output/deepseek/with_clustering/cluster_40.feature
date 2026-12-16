# Cluster: 40
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Sort criteria in spreadsheet documents

  Background:
    Given the application is launched
    And a spreadsheet document is created
    And some data is input in the document

  Scenario Outline: Sort data by first, second, or third sort criteria
    When the user clicks Data - Sort in the main menu
    Then the Sort dialog pops up
    When the user selects "<first_item>" in the 'Sort by' list and chooses 'Ascending' and clicks OK
    Then the data is sorted by the selected item ascending
    When the user performs Undo and Redo several times
    Then Undo and Redo work correctly
    When the user saves and closes the document
    And reopens the document and selects the data and clicks Data - Sort again
    And in the Sort dialog, the user selects "<second_item>" in the "<second_field>" list and chooses "<second_order>" and clicks OK
    Then the data is sorted by the selected criteria accordingly
    When the user clicks Data - Sort
    And in the Sort dialog, the user selects "<third_item>" in the "<third_field>" list and chooses "<third_order>" and clicks OK
    Then the data is sorted by all selected criteria accordingly
    When the user performs Undo and Redo
    Then Undo and Redo work correctly
    When the user saves and closes the document
    And reopens the document
    Then the data sort is not lost

    Examples:
      | first_item | second_field | second_item | second_order | third_field | third_item | third_order |
      | Item A     | Then by      | Item B      | Descending   | Then by     | Item C     | Descending  |
      | Item A     | Then by      | Item B      | Descending   | Then by     | Item C     | Descending  |
      | Item A     | Sort by      | Item B      | Descending   | Sort by     | Item C     | Descending  |
      | Item A     | Then by      | Item B      | Descending   | Then by     | Item C     | Descending  |
      | Item A     | Sort by      | Item B      | Descending   | Sort by     | Item C     | Descending  |