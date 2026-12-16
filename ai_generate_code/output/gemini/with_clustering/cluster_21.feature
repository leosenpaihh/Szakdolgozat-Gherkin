# Cluster: 21
# AI: GEMINI
# Tesztesetek száma: 9

Feature: Spreadsheet Sort Options

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario Outline: Verify general sorting functionality and persistence
    Given data is input into the spreadsheet
    When the user opens the sort dialog
    And the user selects "<sort_item>" in the "Sort by" list as "<order>"
    Then the data is sorted by the selected item in "<order>" order
    And performing undo and redo operations works correctly
    And the document is saved and closed
    And the document is reopened
    Then the sort order is maintained

    Examples:
      | sort_item | order     |
      | Column 1  | Ascending |

  Scenario: Sort columns left to right
    Given data is input in a row
    When the user opens the sort dialog
    And selects Left to right option and check range contains row labels
    Then the data is sorted ascending from left to right
    And undo and redo operations work correctly
    And the document is saved and reopened confirming sort is not lost

  Scenario: Custom sort order from predefined list
    Given the user configures custom sort list "red, yellow, blue, green, white, black" in preferences
    And data is input into the spreadsheet
    When the user selects a sort item and chooses Ascending
    Then the data is sorted in alphabet order
    And after copying data to another sheet and selecting the item, data is sorted in custom order
    And undo and redo work correctly
    And sort is preserved after save and reopen

  Scenario: Case sensitive sorting
    Given the user inputs words with mixed upper and lower case
    When the user sorts by the item in Ascending order
    Then the data is sorted case sensitively
    And undo, redo, and save/reopen operations preserve the sort

  Scenario: Sort with range containing column labels
    Given data is input in the spreadsheet
    When the user performs a sort
    Then the data is sorted ascending
    And performing undo/redo works correctly
    And after copying data and sorting again, the sort is preserved upon reopening

  Scenario: Language based sorting
    Given the user inputs Chinese character data
    When the user sorts by the item in Ascending order
    Then the data is sorted in Pinyin order
    And undo, redo, and save/reopen operations preserve the sort

  Scenario: Sort including and excluding formats
    Given the user inputs data with currency format
    When the user sorts by Units in Ascending order including format
    Then the data is sorted including its format
    And after copying to a new sheet, sorting without format works
    And undo/redo works and sort is preserved after reopening

  Scenario: Custom sort order with new list
    Given the user adds a new custom list "red, yellow, blue, green, white, black" in preferences
    And data is input in the spreadsheet
    When the user performs a sort
    Then the data is sorted in alphabet order
    And after copying to another sheet, the user can sort by the custom order
    And undo/redo works and sort is preserved after reopening