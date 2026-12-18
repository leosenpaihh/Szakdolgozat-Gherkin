# Csoport: 117
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Subtotals Management in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for subtotals

  Scenario Outline: Managing subtotals on different ranges
    Given <Action>
    When <Subtotal Action>
    Then <Expected Result>

    Examples:
      | Action                                                    | Subtotal Action                                               | Expected Result                                                                                      |
      | Select a cell range that you want to calculate subtotals for. | Click 'Data -) Subtotals' and do subtotal on it.          | The subtotal result is displayed in hierarchy according to the option specified.                    |
      | Select another cell range and do subtotal on it.            | Repeat step 2                                              | The subtotal result is displayed in hierarchy according to the option specified.                    |
      | Select one range.                                            | Use 'Delete' button on 'Subtotals' dialog to delete subtotal on this range. | The subtotal result will be deleted correctly.                                                     |
      | Select another range.                                        | Use 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range. | The subtotal result will be deleted one by one. And the layered button bar on the left side will disappear at last. |

  Scenario: Do subtotals on multiple ranges
    Given a reference data set is provided
    When the first cell range is selected for subtotals
    And 'Data -) Subtotals' is clicked 
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected
    And the subtotal is repeated 
    Then the subtotal result is displayed in hierarchy according to the option specified
    And the layered bar on the left side is shown correctly
