# Csoport: 72
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format Functionality

  Background:
    Given I have opened a new text document

  Scenario Outline: Change number format in a table
    Given I create a table and input some numbers in cells
    When I click "Table-)Number Format..."
    Then the Number Format dialog should pop up
    When I change the category to "<Category>"
    And I <Action>
    And I click OK button
    Then the Number Format dialog should close and the number in the cell should change format as set in the dialog
    When I copy the cell number then paste it to another table cell
    Then the paste should be successful and the format should be kept
    When I perform Undo/Redo
    Then the Undo/Redo should be successful

  Examples:
    | Category | Action                                                                                   |
    | Number   | Change the 'Decimal places' to 5 and 'Leading zeroes' to 4, check on 'Negative numbers red' and 'Thousands separator'  |
    | Currency | Select one format                                                                      |
