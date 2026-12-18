# Csoport: 15
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: AOO Test Cases

  Background: 
    Given the application is launched

  Scenario: Subtotals with no column selected for Group by
    When I create a new spreadsheet document
    And I insert some data for Subtotals
    And I select the cell range that I want to calculate subtotals for
    And I click on 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    And I select '-none-' in the 'Group by' combo box on each tab page
    And I ensure there are no check boxes checked in 'Calculate subtotals for' for '1st Group', '2nd Group', and '3rd Group' tab pages
    When I click the 'OK' button
    Then there is no subtotal result displayed

  Scenario: Table alignment and margin with page
    When I create a new writer document
    And I insert a table and set the table alignment as manual, with specified spacing to page
    Then the setting is successful
    And I repeat the previous step for 5 times, changing the alignment to automatic
    Then the setting is successful
    When I save to odt and close the document
    And I reopen the document
    Then the table alignment and spacing to margin are the same as previously set
    When I close the application
    Then the application closes successfully

  Scenario: Sort options direction for sorting columns
    When I create a new spreadsheet document
    And I input some data in one row
    Then the Sort dialog pops up
    When I select 'Left to right (sort columns)' and check 'range contains row labels'
    Then I verify the data is sorted by the selected item ascending from left to right
    When I undo and redo for several times
    Then it works correctly
    When I save and close the document
    And I reopen the document
    Then the sort is not lost
