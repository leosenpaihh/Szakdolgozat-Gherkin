# Csoport: 146
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Spreadsheet Data Subtotals Management

Background:
  Given the application is launched
  And a new spreadsheet document is created
  And the following data is inserted into the sheet:
    | Level | Code | No | Team | Name |
    | BS | 20 | 4 | B | Elle |
    | BS | 20 | 6 | C | Sweet |
    | BS | 20 | 2 | A | Chcomic |
    | CS | 30 | 5 | A | Ally |
    | MS | 10 | 1 | A | Joker |
    | MS | 10 | 3 | B | Kevin |

  Scenario Outline: Verify subtotal calculations and updates
    Given I select the cell range with labels in the first row
    When I open Data - Subtotals
    And I select <group_by_column> in the Group by combo box
    And I select <calculate_column> in the Calculate subtotals for box
    And I select <function> as the function
    And I click OK
    Then the subtotal result is displayed in hierarchy
    When I perform <action>
    Then the subtotal results are refreshed and correct

    Examples:
      | group_by_column | calculate_column | function | action |
      | Level | No | Sum | modify source data |
      | Level | No | Sum | change values in source data |
      | Level | No | Sum | delete rows of source data |

  Scenario: Verify undo and redo functionality for deleted data rows
    Given I select the cell range
    When I open Data - Subtotals
    And I group by Level and calculate sum for No
    And I click OK
    And I delete rows of source data
    And I perform undo
    And I perform redo
    Then the subtotal results work correctly

  Scenario: Verify layered buttons for subtotal results
    Given I select the cell range
    When I open Data - Subtotals
    And I group by Level and calculate sum for No
    And I click OK
    Then the subtotal result is displayed in hierarchy
    When I click the "-" button
    Then the data range folds
    When I click the "+" button
    Then the data range unfolds
    When I click button "1" on the left side bar
    Then all layers are folded showing only column labels and Grand Total
    When I click button "3" on the left side bar
    Then all layers are unfolded showing all data and results
    When I click button "2" on the left side bar
    Then all data layers are unfolded showing column labels and subtotal results

  Scenario: Verify subtotal labels on non-grouped columns
    Given I select the cell range
    When I open Data - Subtotals
    And I group by Level
    And I select a column not used for grouping in Calculate subtotals for
    And I select "Sum" as the function
    And I click OK
    Then the subtotal result is displayed correctly
    And the labels for each group follow the format "{value} Sum"
