# Csoport: 72
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-707_Number_Format.html
# Teszt: AOOTest-708_Number_Format_-_Currency.html

Feature: Table Number Formatting

  Scenario: AOOTest-707 Number Format
    Given a new text document
    And a table with numbers in cells
    When I click "Table->Number Format..."
    And I change category to "Number"
    And I set "Decimal places" to 5
    And I set "Leading zeroes" to 4
    And I check "Negative numbers red"
    And I check "Thousands separator"
    And I click "OK"
    Then the number format should update
    When I copy the cell and paste it to another cell
    Then the format should be preserved
    When I perform undo and redo
    Then undo and redo should be successful

  Scenario: AOOTest-708 Number Format - Currency
    Given a new text document
    And a table with numbers in cells
    When I click "Table->Number Format..."
    And I change category to "Currency"
    And I select a format
    And I click "OK"
    Then the number format should update
    When I copy the cell and paste it to another cell
    Then the format should be preserved
    When I perform undo and redo
    Then undo and redo should be successful
