# Csoport: 72
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Number Format Functionality

  Background:
    Given a New a Text Document

  Scenario: Change cell number format to Number
    When I create a table and input some Number in cells
    And I click 'Table-)Number Format...'
    Then Number Format dialog should pop up
    When I change Category to 'Number'
    And I change the 'Decimal places' to 5 and 'Leading zeroes' to 4
    And I check on 'Negative numbers red' and 'Thousands separator'
    And I click OK button
    Then Number Format dialog should close and the number in the cell should change the format as I set in the dialog
    When I copy the cell Number then paste it to another table cell
    Then Paste should be successful and the format should be kept
    When I undo/redo
    Then Undo/Redo should be successful

  Scenario: Change cell number format to Currency
    When I create a table and input some numbers in cells
    And I click 'Table-)Number Format...'
    Then Number Format dialog should pop up
    When I change Category to 'Currency'
    And I select one Format
    And I click OK button
    Then Number Format dialog should close and the number in the cell should change the format as I set in the dialog
    When I copy the cell Number then paste it to another table cell
    Then Paste should be successful and the format should be kept
    When I undo/redo
    Then Undo/Redo should be successful
