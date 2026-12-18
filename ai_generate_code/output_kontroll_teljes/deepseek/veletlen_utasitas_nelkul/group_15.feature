# Csoport: 15
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: Data Subtotals No Column Selected For Group By
  Scenario: AOOTest-367 Data-Subtotals No column selected for Group by
    Given I launch the application
    When I create a new spreadsheet document
    And I insert some data for Subtotals
    And I select the cell range that I want to calculate subtotals for
    And I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When I select '-none-' in the 'Group by' combo box on each tab page
    And I make sure there is no check box checked in the 'Calculate subtotals for' box on '1st Group', '2nd Group' and '3rd Group' tab pages
    And I click 'OK' button
    Then there is no subtotal result displayed

Feature: Table Alignment and Margin with Page
  Scenario: AOOTest-98 Table-Alignment and Margin with Page
    Given I open AOO
    When I create a new writer document
    Then new document is created successfully
    When I insert a table and set table alignment as manual with table left, right, below, above spacing to page if possible
    Then setting is successful
    When I repeat step 2 for 5 times and set table alignment as automatic, center, left, right, from left
    Then setting is successful
    When I save to odt, close and reopen to check the table alignment and spacing to margin
    Then it is the same with setting in step 2 and 3
    When I close AOO
    Then close is successful

Feature: Sort Options Direction Sort Columns
  Scenario: AOOTest-344 Sort Options Direction Sort columns
    Given I launch the application and create a sc document
    When I input some data in one row
    Then Sort dialog pops up
    When I select Left to right (sort columns) in Options and check range contains row labels
    Then data is sorted by the selected item ascending from left to right
    When I undo and redo for several times
    Then it works correctly
    When I save and close the document
    And I reopen the document
    Then sort is not lost
