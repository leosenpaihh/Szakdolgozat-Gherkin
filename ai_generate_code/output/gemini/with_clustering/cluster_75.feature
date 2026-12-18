# Cluster: 75
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Spreadsheet Fill Operations

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify fill direction operations
    Given the user inputs data into the spreadsheet
    And a range of cells is selected
    When the user checks the Fill menu
    Then the <direction> menu item should be disabled if the selection size is insufficient
    When the user selects <direction> from the Fill menu
    Then the selected range is filled with the contents of the <source> cells
    And original contents in those cells are overwritten
    And undo and redo operations perform properly
    And the file is saved and re-opened
    And the filled contents are persisted

    Examples:
      | direction | source     |
      | Left      | far right  |
      | Up        | bottommost |

  Scenario Outline: Repeat and test multiple ranges
    Given the user inputs <data> into a range of <range_type>
    When the user selects <direction> from the Fill menu
    Then the range is correctly filled based on <direction> logic

    Examples:
      | direction | data           | range_type       |
      | Left      | text and value | multiple columns |
      | Left      | text and value | single row       |
      | Up        | text and value | multiple rows    |
      | Up        | text and value | single column    |