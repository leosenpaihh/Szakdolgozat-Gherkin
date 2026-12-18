# Csoport: 146
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals Functionality

  Background: 
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for Subtotals with the following reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario Outline: Refresh results after modifying source data
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select "<group_by>" in the 'Group by' combo box
    And I select "<calculate_subtotals_for>" in the 'Calculate subtotals for' box
    And I select "<function>" in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed correctly in hierarchy
    When I <action> source data
    Then the results will be <expected_result>

    Examples:
      | group_by | calculate_subtotals_for | function | action                            | expected_result                        |
      | column1  | column2                | Sum      | modify                          | refreshed automatically and correct    |
      | column1  | column2                | Sum      | delete rows                    | recalculated and refreshed automatically|

  Scenario: Verify layered buttons on left side bar for subtotal results
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals'
    Then the 'Subtotals' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select "Group by" in the 'Group by' combo box
    And I select "Sum" in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy
    When I click the '-' button to fold the data range
    Then it works successfully
    When I click the '+' button to unfold the data range
    Then it works successfully
    When I click the '1' button on the top of the left side bar
    Then all layers will be folded showing only labels and Grand Total
    When I click the '3' button on the top of the left side bar
    Then all layers will be unfolded showing all data and results
    When I click the '2' button on the top of the left side bar
    Then all data layers will be unfolded showing labels and subtotal results

  Scenario: Validate subtotal labels when not using "Group by" column
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select "Group by" in the 'Group by' combo box
    And I select "Sum" in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed correctly
    When I check the labels for subtotal results
    Then the labels' format for each group is {value} {Function}
