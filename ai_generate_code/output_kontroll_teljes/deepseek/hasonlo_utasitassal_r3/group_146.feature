# Csoport: 146
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals

  Scenario Outline: Subtotals are refreshed automatically when source data is modified
    Given a spreadsheet document with subtotal source data
    And the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears with "1st Group" tab active and "Group by" defaulting to the first column label
    When the "Group by" column is selected
    And a numeric column is checked in "Calculate subtotals for"
    And the function "<function>" is selected in "Use function"
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the source data is modified by <modification>
    Then the subtotal results are recalculated and refreshed automatically and correctly

    Examples:
      | function | modification       |
      | Sum      | changing values    |
      | Sum      | modifying content  |

  Scenario Outline: Subtotals recalculate and refresh when source data rows are deleted
    Given a spreadsheet document with subtotal source data
    And the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears with "1st Group" tab active and "Group by" defaulting to the first column label
    When the "Group by" column is selected
    And a numeric column is checked in "Calculate subtotals for"
    And the function "Sum" is selected in "Use function"
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When rows of source data are deleted
    Then the subtotal results are recalculated and refreshed automatically and correctly
    When the action is undone and redone
    Then it works correctly

  Scenario Outline: Layered buttons on the left sidebar control subtotal result display
    Given a spreadsheet document with subtotal source data
    And the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotals" dialog appears with "1st Group" tab active and "Group by" defaulting to the first column label
    When the "Group by" column is selected
    And a numeric column is checked in "Calculate subtotals for"
    And the function "Sum" is selected in "Use function"
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the "<button>" button is clicked
    Then <result>

    Examples:
      | button | result                                                                     |
      | -      | the data range folds successfully                                          |
      | +      | the data range unfolds successfully                                        |
      | 1      | all layers are folded showing only column labels and Grand Total           |
      | 3      | all layers are unfolded showing all data and results                       |
      | 2      | all data layers are unfolded showing only column labels and subtotal results |

  Scenario Outline: Subtotal label on a column not used for Group by
    Given a spreadsheet document with subtotal source data
    And the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears with "1st Group" tab active and "Group by" defaulting to the first column label
    When the "Group by" column is selected
    And one numeric column not equal to the "Group by" column is checked in "Calculate subtotals for"
    And the function "Sum" is selected in "Use function"
    And OK is clicked
    Then the subtotal result is displayed correctly
    And the labels for each group are formatted as "{value} {Function}"
