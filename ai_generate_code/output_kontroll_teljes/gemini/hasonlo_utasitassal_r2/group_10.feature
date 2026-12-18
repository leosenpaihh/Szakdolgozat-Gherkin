# Csoport: 10
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Convert Tables and Text in Documents

  Background:
    Given a new text document is opened

  Scenario Outline: Convert Table to Text
    Given a table is created with data
    And a nested table is created if required
    When I select the table and choose Table > Convert > Table to Text
    Then the Convert Table to Text dialog pops up
    And I choose an option for separated text and confirm with OK
    And the conversion is performed successfully
    And undo and redo operations are successful

    Examples:
      | Test_ID    |
      | AOOTest-701 |
      | AOOTest-689 |
      | AOOTest-709 |

  Scenario Outline: Convert Text to Table
    Given text data is entered and separated by <separator>
    And the text data is selected
    When I choose Table > Convert > Text to Table
    Then the Convert Text to Table dialog pops up
    And I choose an option based on <separator> and confirm with OK
    And the conversion is performed successfully
    And undo and redo operations are successful

    Examples:
      | Test_ID    | separator |
      | AOOTest-690 | blank or tab or comma |
      | AOOTest-702 | blank or tab or comma |
