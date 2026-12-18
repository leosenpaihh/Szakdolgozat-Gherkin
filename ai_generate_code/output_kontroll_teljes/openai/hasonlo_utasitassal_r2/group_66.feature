# Csoport: 66
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-700_Nested_Table_-_Column_Width.html
# Teszt: AOOTest-683_20121024_AutoFit_-_Column.html

Feature: Column Width Adjustment in Nested Tables

  Background:
    Given I have a new text document

  Scenario Outline: Adjusting column width in nested tables
    When I create a table and insert another table in a cell
    And I input some data in the inner table
    And I select menu Table -> AutoFit -> <autoFitOption>
    Then <expectedResult>

  Examples:
    | autoFitOption               | expectedResult                                   |
    | Column Width                | The Column width dialog pops up                  |
    | Optimal Column Width        | The column width is adjusted to match the contents of the cell |
