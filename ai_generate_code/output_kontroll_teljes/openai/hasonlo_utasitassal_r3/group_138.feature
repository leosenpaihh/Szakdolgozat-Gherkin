# Csoport: 138
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell Properties for Numbers

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Negative numbers red functionality
    Given I input <input_numbers> into some cells
    When I enter 'Format Cells' dialog and activate Numbers tab
    Then Category should be General by default
    And Negative numbers red check box should be disabled
    When I change category <category>
    Then Negative numbers red check box is enabled only when category is Number, Percent, or Currency
    When I check on Negative numbers red check box
    Then check box is checked
    And preview in preview field should update properly
    When I click OK button
    Then specified number format should be applied properly
    And negative should display in red
    When I select some of the cells and uncheck Negative numbers red check box in dialog
    Then selected negative should display in default color
    And I repeat the steps several times with different categories 
    Then the behavior should be consistent
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then file should be saved properly

  Examples:
    | input_numbers                         | category   |
    | negative numbers and positives        | Currency   |
    | negative whole number                 | Number     |
    | negative decimal                      | Percent    |

  Scenario Outline: Thousands separator functionality
    Given I input <input_numbers> into some cells
    When I enter 'Format Cells' dialog and activate Numbers tab
    Then Category should be General by default
    And Thousands separator check box should be disabled
    When I change category <category>
    Then Thousands separator check box is enabled only when category is Number, Percent, or Currency
    When I check on Thousands separator check box
    Then check box is checked
    And preview in preview field should update properly
    When I click OK button
    Then specified number format should be applied properly
    And proper separator is inserted between thousands
    When I select some of the cells and uncheck Thousands separator check box in dialog
    Then separators should not be removed
    And I repeat the steps several times with different categories 
    Then the behavior should be consistent
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then file should be saved properly

  Examples:
    | input_numbers               | category  |
    | numbers with separators     | Currency  |
    | numbers without separators   | Number    |
    | decimal numbers             | Percent   |
