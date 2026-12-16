# Cluster: 10
# AI: OPENAI
# Tesztesetek száma: 5

Feature: Table Conversion Functionality

  Background:
    Given I have a new Text Document

  Scenario Outline: Converting tables to text
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                             | expected_result                         |
      | Create a table, create another table in a cell, and input some data in it                       | Convert Table to Text Successfully      |
      | Select menu Table-)Convert -)Table to Text                                                    | Convert Table to Text dialog pops up    |
      | Choose an option for separate text, OK                                                           | Convert Table to Text Successfully      |
      | Undo/Redo                                                                                         | Successfully                            |
      | Manual                                                                                            | Importance:                             |

  Scenario Outline: Converting text to tables
    When I <action>
    Then <expected_result>

    Examples:
      | action                                                                                          | expected_result                         |
      | input some data and separate them by blank or tab or ,select these data                       | Convert Text to Table Successfully      |
      | Select menu Table-)Convert -)Text to Table                                                   | Convert Text to Table dialog pops up    |
      | Choose an option for separate text according your input, OK                                    | Convert Text to Table Successfully      |
      | Undo/Redo                                                                                       | Successfully                            |
      | Manual                                                                                          | Importance:                             |