# Csoport: 10
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Table Conversion Functionality

  Background:
    Given a new Text Document

  Scenario Outline: Convert table to text
    When <action>
    Then <expected_result>
    And <undo_redo>
    And <manual>

    Examples:
      | action                                                                           | expected_result                    | undo_redo    | manual         |
      | Create a table, create another table in a cell, and input some data in it      | Convert Table to Text dialog pops up  | Successfully  | Importance:    |
      | Select menu Table-)Convert -)Table to Text                                      | Convert Table to Text dialog pops up  | Successfully  | Importance:    |
      | Select menu Table-)Convert -)Table to Text...                                   | Convert Table to Text dialog pops up  |                | Importance:    |

  Scenario Outline: Convert text to table
    When <action>
    Then <expected_result>
    And <undo_redo>
    And <manual>

    Examples:
      | action                                                                           | expected_result                    | undo_redo    | manual         |
      | Input some data and separate them by blank or tab or ,select these data        | Convert Text to Table dialog pops up | Successfully  | Importance:    |
      | Create a table, in a cell, input some data and separate them by blank or tab     | Convert Text to Table dialog pops up | Successfully  | Importance:    |
