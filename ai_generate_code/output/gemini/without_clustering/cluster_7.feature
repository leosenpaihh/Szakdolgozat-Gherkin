# Cluster: 7
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
Feature: Calculate subtotals when no column is selected

Background:
Given the application is launched
And a new spreadsheet document is created
And data is inserted with columns "Level", "Code", "No.", "Team Name" and rows "BS, 20, 4, B, Elle", "OS, 20, 6, C, Sweet", "BS, 20, 2, A, Chcomic", "MS, 30, 5, A, Ally", "CS, 10, 1, A, Joker", "MS, 10, 3, B, Kevin"

Scenario: Calculate subtotals with default settings and no columns selected
Given I select the cell range containing the data
When I click "Data" then "Subtotals"
Then the "Subtotal" dialog appears
And the "1st Group" tab is active
And the "Group by" combo box defaults to the first column label
And no check boxes are checked in "Calculate subtotals for" across all tabs
When I click "OK"
Then there are no subtotal results
And the data is sorted according to the "Group by" column
When I press "Ctrl+Z"
Then the undo operation is successful

Scenario: Calculate subtotals without pre-sorting
Given I select the cell range containing the data
When I click "Data" then "Subtotals"
And no check boxes are checked in "Calculate subtotals for" across all tabs
And I uncheck "Pre-sort area according to groups" on the "Options" tab
When I click "OK"
Then there are no subtotal results
And the data is not sorted

# Source: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
Feature: Subtotals Data Sorting

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert the following data:
      | Level | Code | No | Team | Name |
      | BS    | 20   | 4  | B    | Elle |
      | BS    | 20   | 6  | C    | Sweet |
      | BS    | 20   | 2  | A    | Chcomic |
      | CS    | 30   | 5  | A    | Ally |
      | MS    | 10   | 1  | A    | Joker |
      | CS    | 10   | 3  | B    | Kevin |

  Scenario: Subtotals with pre-sort disabled
    Given I select the cell range for subtotals
    When I click Data then Subtotals
    Then the Subtotal dialog appears
    And the current tab page is 1st Group
    And the Group by combo box defaults to the first column label
    When I select a column label in the Group by combo box
    And I select a check box in the Calculate subtotals for box
    And I select the function Sum in the Use function box
    And I shift to tab page Options
    And I uncheck the check box pre-sort area according to groups
    Then all items below label Sort are disabled
    When I click OK
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted

