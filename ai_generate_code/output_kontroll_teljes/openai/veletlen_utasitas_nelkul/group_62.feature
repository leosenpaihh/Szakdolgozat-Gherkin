# Csoport: 62
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Data Subtotals and Table Creation

  Background:
    Given a spreadsheet application is open

  Scenario: Calculate subtotals for a range of cells
    Given input data into a range of cells from row 1048560 to 1048570
    When I click 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select the column that I want to add the subtotals to in the 'Group By' box
    And I select the check boxes for the columns containing the values that I want to subtotal in the 'Calculate subtotals for' box
    And I select the function that I want to use to calculate the subtotals in the 'Use function' box
    When I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: Create a table with column header in a frame
    Given I create a new text document and then a new frame in it
    When I select menu Table-)Insert-)Table...
    Then the 'Create Table' dialog pops up
    When I check the 'Column Header' check box
    And I change Columns and Rows to '5'
    Then the change is successful
    When I check the 'Repeats at the top of each page'
    And I change the 'The first (n) rows' to 2
    Then the change is successful
    When I click the OK button
    Then the 'Create Table' dialog is closed and the table is created in the frame successfully
    When I input some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When I undo/redo some times
    Then it should undo/redo correctly
