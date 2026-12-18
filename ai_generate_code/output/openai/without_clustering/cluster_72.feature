# Cluster: 72
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-707_Number_Format.html
Feature: Number Format in Table Cells

  Background:
    Given I have a text document
    And I have created a table and input some numbers in the cells

  Scenario: Change number format and verify changes
    When I click on 'Table-)Number Format...'
    Then the Number Format dialog should pop up
    When I change the category to 'Number'
    And I change the 'Decimal places' to 5 and 'Leading zeroes' to 4
    And I check 'Negative numbers red' and 'Thousands separator'
    And I click the OK button
    Then the Number Format dialog should close
    And the number in the cell should change format as set in the dialog

  Scenario: Copy and paste formatted number
    Given the number in the cell is formatted
    When I copy the cell number
    And I paste it to another table cell
    Then the paste should be successful
    And the format should be kept

  Scenario: Undo and redo actions
    When I perform an undo action
    Then the action should be successful
    When I perform a redo action
    Then the action should be successful

  Scenario: Manual checks
    Given I acknowledge the importance of manual checks

# Source: AOOTest-708_Number_Format_-_Currency.html
Feature: Number Format - Currency

  Background:
    Given I have a document open

  Scenario: Change number format to currency and verify
    When I create a table and input some numbers in cells
    And I click 'Table-)Number Format...'
    Then the Number Format dialog should pop up
    When I change Category to 'Currency'
    And I select one Format
    And I click OK button
    Then the Number Format dialog should close
    And the number in the cell should change the format as I set in the dialog
    When I copy the cell number
    And I paste it to another table cell
    Then the paste should be successful and the format should be kept
    When I perform Undo/Redo
    Then Undo/Redo should be successful

