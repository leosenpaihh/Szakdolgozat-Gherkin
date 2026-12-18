# Csoport: 72
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format

  Background:
    Given a new text document

  Scenario Outline: Change number format
    When I create a table and input some numbers in cells
    And I click 'Table-)Number Format...'
    Then the Number Format dialog should pop up
    When I change the Category to <Category>
    And I <Action1>
    And I click OK button
    Then the Number Format dialog should close and the number in the cell should change the format as set in the dialog
    When I copy the cell number then paste it to another table cell
    Then the paste should be successful and the format should be kept
    When I perform Undo/Redo
    Then the Undo/Redo should be successful

  Examples:
    | Category | Action1                                                   |
    | Number   | Change the 'Decimal places' to 5 and 'Leading zeroes' to 4. Check on 'Negative numbers red' and 'Thousands separator' |
    | Currency | Select one Format                                         |
