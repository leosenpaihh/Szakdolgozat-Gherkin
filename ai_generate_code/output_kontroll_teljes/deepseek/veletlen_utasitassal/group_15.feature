# Csoport: 15
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-367_Data-Subtotals_No_column_selected_for_Group_by.html
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-344_Sort_Options_Direction_Sort_columns.html

Feature: Spreadsheet Subtotals, Writer Table Alignment, and Calc Sort Options

  Scenario: AOOTest-367 Data Subtotals with no column selected for Group by
    Given the application is launched
    And a new spreadsheet document is created
    And data is inserted for Subtotals
    When the cell range for subtotals calculation is selected
    And Data > Subtotals is clicked
    Then the Subtotal dialog appears with the 1st Group tab active
    And the Group by combo box uses the first column label as default
    When -none- is selected in the Group by combo box on each tab page
    And no checkboxes are checked in Calculate subtotals for on 1st Group, 2nd Group, and 3rd Group tab pages
    And OK is clicked
    Then no subtotal result is displayed

  Scenario: AOOTest-98 Table alignment and margin with page
    Given AOO is open
    When a new Writer document is created
    Then the document is created successfully
    When a table is inserted and table alignment is set to manual with left, right, below, above spacing to page
    Then the setting is applied successfully
    When step 2 is repeated 5 times with table alignment set to automatic, center, left, right, from left
    Then the setting is applied successfully
    When the document is saved to odt, closed, and reopened
    Then the table alignment and spacing to margin are the same as in steps 2 and 3
    When AOO is closed
    Then AOO closes successfully

  Scenario: AOOTest-344 Sort Options Direction Sort columns
    Given the application is launched and a spreadsheet document is created
    And data is input in one row
    When the Sort dialog is opened
    And in Options, Left to right (sort columns) is selected and range contains row labels is checked
    Then the data is sorted by the selected item ascending from left to right
    When Undo and Redo are performed several times
    Then they work correctly
    When the document is saved and closed
    And the document is reopened
    Then the sort settings are not lost
