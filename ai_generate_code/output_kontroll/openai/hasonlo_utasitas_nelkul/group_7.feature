# Csoport: 7
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert some data for Subtotals

  Scenario: Calculate subtotals for no column selected
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I make sure there is no check box checked in box 'Calculate subtotals for' in any tab page
    When I click 'OK' button
    Then there is no subtotal results
    And the data are sorted according to the values in the column of which label is selected in combo box Group by
    When I press Ctrl_Z to undo it
    Then it works successfully
    When I repeat step 2 and 3
    And I uncheck the 'Pre-sort area according to groups' on 'Options' tab page
    When I click 'OK' button
    Then there is no subtotal results
    And the data are not sorted

  Scenario: Options - Sort do not sort
    Given I select the cell range that I want to calculate subtotals for
    When I click 'Data) Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I select a column label in the 'Group by' combo box which will be used to group the data
    And I select a check box of the column labels which contain numbers that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function 'Sum' in the 'Use function' box
    When I shift to tab page 'Options'
    Then the tab page 'Options' appears
    And I uncheck the check box 'pre-sort area according to groups'
    Then all items below label 'Sort' are disabled
    When I click 'OK' button
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted
