# Csoport: 7
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html
# Teszt: AOOTest-624_AutoText_-_Insert_AutoText_by_button.html

Feature: Document Functionality

  Background:
    Given the application is launched and a document is created

  Scenario Outline: Sort Options and Verify Functionality
    When <action>
    Then <result>
    
  Examples:
    | action                                                                           | result                                               |
    | Input some data in one row, for example,                                        | Sort dialog pops up.                                |
    | In Options, Select Left to right(sort columns), and check range contains row labels | Verify data is sorted by the selected item ascending from left to right. |
    | Undo * Redo for several times.                                                  | Work correctly.                                     |
    | Save and close document.                                                         |                                                    |
    | Reopen document.                                                                 | Sort is not lost.                                   |

  Scenario: Insert AutoText by Button
    When new a Text Document
    Then The Auto Text dialog pops up
    When Select an Autotext entry, click Insert button
    Then The auto text is inserted to the document
