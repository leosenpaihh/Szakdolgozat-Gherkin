# Csoport: 15
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: Subtotals and Table Alignment Functions

  Background:
    Given the application is launched

  Scenario: Calculate subtotals with no column selected for Group by
    When a new spreadsheet document is created
    And data is inserted for subtotals
    And the cell range for subtotals is selected
    And 'Data' -> 'Subtotals' is clicked
    Then the 'Subtotal' dialog appears with the current tab page as '1st Group'
    And '-none-' is selected in the 'Group by' combo box on each tab page
    And no check boxes are checked in the 'Calculate subtotals for' box on '1st Group', '2nd Group', and '3rd Group' tab pages
    When the 'OK' button is clicked
    Then no subtotal result is displayed

  Scenario: Test table alignment and margin with page
    When a new writer document is created
    And a table is inserted with manual alignment and spacing settings
    Then the settings are applied successfully
    And this is repeated for 5 times with automatic alignments
    Then the settings are applied successfully
    When the document is saved as ODT, closed, and reopened
    Then the table alignment and spacing match the settings
    When the application is closed
    Then the application closes successfully

  Scenario: Sort options direction for columns
    When a spreadsheet document is created
    And data is input in one row
    Then the Sort dialog pops up
    And 'Left to right' is selected in Options with row labels checked
    Then the data is sorted by the selected item ascending from left to right
    When undo and redo actions are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort is not lost
