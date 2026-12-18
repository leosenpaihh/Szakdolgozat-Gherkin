# Csoport: 10
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Convert Tables and Text in Documents

  Background:
    Given a new text document

  Scenario Outline: Convert table to text
    When <action>
    Then <dialog>
    And <option>
    Then <result>
    And <undo_redo>
    And <manual>

  Examples:
    | action                                                        | dialog                                   | option                                      | result                          | undo_redo          | manual      |
    | Create a table, create another table in a cell, and input some data in it | Convert Table to Text dialog pops up   | Choose an option for separate text, OK     | Convert Table to Text Successfully | Undo/Redo          | Importance: |
    | Create a table and input some data in it                     | Convert Table to Text dialog pops up   | Choose an option for separate text, OK     | Convert Table to Text Successfully | Undo/Redo          | Importance: |
    | Create a table and input some data in it                     | Convert Table to Text dialog pops up   | Choose an option for separate text, OK     | Convert Table to Text Successfully |                    | Importance: |
    | Create a table and input some data in it                     | Convert Table to Text dialog pops up   | Choose an option for separate text, OK     | Convert Table to Text Successfully |                    | Importance: |
    
  Scenario Outline: Convert text to table
    When <action>
    Then <dialog>
    And <option>
    Then <result>
    And <undo_redo>
    And <manual>

  Examples:
    | action                                                        | dialog                                   | option                                      | result                          | undo_redo          | manual      |
    | Input some data and separate them by blank or tab or comma, select these data | Convert Text to Table dialog pops up   | Choose an option for separate text according to your input, OK | Convert Text to Table Successfully | Undo/Redo          | Importance: |
    | Input some data and separate them by blank or tab or comma, select these data | Convert Text to Table dialog pops up   | Choose an option for separate text according to your input, OK | Convert Text to Table Successfully |                    | Importance: |
