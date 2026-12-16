# Cluster: 14
# AI: DEEPSEEK
# Tesztesetek száma: 9

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And data for subtotals is inserted with columns Level, Code, No., Team Name
    And the cell range for subtotals is selected

  Scenario Outline: Subtotals with different functions
    When "Data - Subtotals" is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box defaults to the first column label
    When a column label is selected in the Group by combo box
    And a check box of a column label is selected in the Calculate subtotals for box
    And the function "<function>" is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the cell containing the subtotal result is clicked
    Then the formula "<formula>" is shown in the formula bar

    Examples:
      | function              | formula     |
      | Average               | =SUBTOTAL(1,...) |
      | Count(numbers only)   | =SUBTOTAL(2,...) |
      | Max                   | =SUBTOTAL(4,...) |
      | Min                   | =SUBTOTAL(5,...) |
      | Product               | =SUBTOTAL(6,...) |
      | StDevP(population)    | =SUBTOTAL(8,...) |
      | Sum                   | =SUBTOTAL(9,...) |
      | Var(sample)           | =SUBTOTAL(10,...) |

  Scenario: No column selected for Group by
    When "Data - Subtotals" is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box defaults to the first column label
    When "-none-" is selected in the Group by combo box on each tab page
    And no check box is checked on the 1st Group, 2nd Group, and 3rd Group tab pages in the Calculate subtotals for box
    And OK is clicked
    Then no subtotal result is displayed