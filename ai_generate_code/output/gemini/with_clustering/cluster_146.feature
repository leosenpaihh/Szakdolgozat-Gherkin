# Cluster: 146
# AI: GEMINI
# Tesztesetek száma: 5

Feature: Data Subtotals Management

  Background:
    Given I have launched the application
    And I have created a new spreadsheet document
    And I have inserted the following source data:
      | Level | Code | No | Team | Name |
      | BS    | 20   | 4  | B    | Elle |
      | BS    | 20   | 6  | C    | Sweet |
      | BS    | 20   | 2  | A    | Chcomic |
      | CS    | 30   | 5  | A    | Ally |
      | MS    | 10   | 1  | A    | Joker |
      | MS    | 10   | 3  | B    | Kevin |
    And I select the cell range for subtotal calculation
    When I click "Data -> Subtotals"
    Then the "Subtotal" dialog appears with the "1st Group" tab active
    And the "Group by" combo box defaults to the first column label

  Scenario Outline: Modify and update subtotal results
    When I group by "<group_column>"
    And I select the column "<calculate_column>" for subtotals
    And I select the function "<function>"
    And I click "OK"
    Then the subtotal result is displayed in hierarchy
    And I perform the action "<data_modification>"
    Then the subtotal results are refreshed and recalculated correctly

    Examples:
      | group_column | calculate_column | function | data_modification |
      | Level        | No               | Sum      | modify source data |
      | Level        | No               | Sum      | change cell values |
      | Level        | No               | Sum      | delete rows        |

  Scenario: Verify Undo and Redo for data changes
    When I group by "Level"
    And I select the column "No" for subtotals
    And I select the function "Sum"
    And I click "OK"
    And I delete rows of source data
    And I perform an Undo and Redo
    Then the subtotal results are recalculated and refreshed correctly

  Scenario: Interact with subtotal layered buttons
    When I group by "Level"
    And I select the column "No" for subtotals
    And I select the function "Sum"
    And I click "OK"
    And I click the "-" button to fold the data range
    Then the data range is folded successfully
    And I click the "+" button to unfold the data range
    Then the data range is unfolded successfully
    And I click the "1" button
    Then all layers are folded showing only column labels and Grand Total
    And I click the "3" button
    Then all layers are unfolded showing all data and results
    And I click the "2" button
    Then data layers are unfolded showing only column labels and subtotal results

  Scenario: Subtotal a column different from Group by
    When I group by "Level"
    And I select the column "No" for subtotals
    And I select the function "Sum"
    And I click "OK"
    Then the subtotal result is displayed correctly
    And the labels for each group follow the format "{value} {Function}"