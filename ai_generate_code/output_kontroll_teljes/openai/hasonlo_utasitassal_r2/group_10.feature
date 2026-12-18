# Csoport: 10
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Table Conversion Functionality

  Background:
    Given I have a new Text Document

  Scenario Outline: Convert table to text
    When <action>
    Then <expected_result>

  Examples:
    | action                                                            | expected_result                     |
    | create a table, create another table in a cell, and input data   | Convert Table to Text dialog pops up |
    | select menu Table-)Convert -)Table to Text                       | Convert Table to Text Successfully   |
    | choose an option for separate text, OK                            |                                      |
    | undo/redo                                                         | Successfully                        |
    | manual                                                            | Importance:                         |

  Scenario Outline: Convert text to table
    When <action>
    Then <expected_result>

  Examples:
    | action                                                                 | expected_result                     |
    | input some data and separate them by blank or tab or, select these data | Convert Text to Table dialog pops up |
    | select menu Table-)Convert -)Text to Table                          | Convert Text to Table Successfully   |
    | choose an option for separate text according to input, OK            |                                      |
    | undo/redo                                                            | Successfully                        |
    | manual                                                               | Importance:                         |
