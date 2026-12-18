# Cluster: 197
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Spreadsheet Filter Operations

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Data filtering operations in spreadsheet
    Given I input the following data in range A1:C24
      | Column1 | Column2 |
      | Month   | Sales   |
      | Jan     | 1200    |
      | Jan     | 1500    |
      | Jan     | 1800    |
      | Jan     | 1600    |
      | Jan     | 1200    |
      | Jan     | 1500    |
      <ExtraData>
    When I perform the <FilterType> operation
    Then the filter results should be correctly processed

    Examples:
      | FilterType              | ExtraData       |
      | Standard Filter Copy to | |
      | Case sensitive Filter   | | Feb, 1800 |
      | VLOOKUP Instant Filter  | |