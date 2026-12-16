# Cluster: 14
# AI: GEMINI
# Tesztesetek száma: 9

Feature: Data Subtotals functionality in spreadsheet

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert data into the spreadsheet

  Scenario Outline: Calculate subtotals using different functions
    When I select the cell range for subtotals
    And I click "Data" then "Subtotals"
    Then the "Subtotal" dialog should appear with the "1st Group" tab active
    When I select a column label in "Group by"
    And I select a column label in "Calculate subtotals for"
    And I select the function "<Function>" in the "Use function" box
    And I click the "OK" button
    Then the subtotal result is displayed in hierarchy
    And the formula bar should display "<Formula>" for the subtotal cell

    Examples:
      | Function              | Formula           |
      | StDevP(population)    | =SUBTOTAL(8,...)  |
      | Sum                   | =SUBTOTAL(9,...)  |
      | Product               | =SUBTOTAL(6,...)  |
      | Min                   | =SUBTOTAL(5,...)  |
      | Var(sample)           | =SUBTOTAL(10,...) |
      | Max                   | =SUBTOTAL(4,...)  |
      | Count(numbers only)   | =SUBTOTAL(2,...)  |
      | Average               | =SUBTOTAL(1,...)  |

  Scenario: Verify subtotals when no column is selected for grouping
    When I select the cell range for subtotals
    And I click "Data" then "Subtotals"
    Then the "Subtotal" dialog should appear
    When I select "-none-" in the "Group by" combo box for all tabs
    And I ensure no check box is selected in "Calculate subtotals for" for all tabs
    And I click the "OK" button
    Then there is no subtotal result displayed