# Cluster: 14
# AI: OPENAI
# Tesztesetek száma: 9

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data for subtotals is inserted

  Scenario Outline: Calculate subtotals using different functions
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data-) Subtotals'
    Then the 'Subtotal' dialog appears and the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select "<groupBy>" in the 'Group by' combo box
    And I select "<subtotalColumn>" in the 'Calculate subtotals for' box
    And I select the function "<function>" in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    And I click the cell that contains the result of subtotal
    Then there is a formula =SUBTOTAL(<formulaNum>,...) shown in the formula bar

  Examples:
    | groupBy       | subtotalColumn | function                | formulaNum |
    | column label  | column label   | StDevP(population)      | 8          |
    | -none-        | none           | -                       | -          |
    | column label  | column label   | Sum                     | 9          |
    | column label  | column label   | Product                 | 6          |
    | column label  | column label   | Min                     | 5          |
    | column label  | column label   | Var(sample)             | 10         |
    | column label  | column label   | Max                     | 4          |
    | column label  | column label   | Count(numbers only)     | 2          |
    | column label  | column label   | Average                 | 1          |