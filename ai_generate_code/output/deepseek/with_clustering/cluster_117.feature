# Cluster: 117
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Data Subtotals on Different Ranges in One Sheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for Subtotals

  Scenario: Delete subtotals on different subtotal ranges in one sheet
    When a cell range is selected to calculate subtotals
    And "Data -> Subtotals" is clicked and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the option specified
    When subtotal is applied on each data range
    And one range is selected
    And the "Delete" button on the "Subtotals" dialog is used to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the "Delete" button on the "Subtotals" dialog is used to delete subtotal on each data range
    Then the subtotal result is deleted one by one
    And the layered button bar on the left side disappears at last

  Scenario: Apply subtotals on multiple ranges in one sheet
    When a cell range is selected to calculate subtotals
    And "Data -> Subtotals" is clicked and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected
    And subtotal is applied on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    And the layered bar on the left side is shown correctly