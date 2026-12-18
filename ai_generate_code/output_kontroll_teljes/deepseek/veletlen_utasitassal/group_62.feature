# Csoport: 62
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Spreadsheet and Text Document Operations

  Scenario: Calculate subtotals for a range of cells
    Given input data into a range of cells from row 1048560 to 1048570 with the first row as column labels
    And the area to calculate subtotals for is selected in the sheet
    When the user clicks 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    When the user selects the column in the 'Group By' box
    And selects the check boxes for the columns in the 'Calculate subtotals for' box
    And selects the function in the 'Use function' box
    And clicks the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: Create a table with column header in a frame
    Given a new Text Document with a new Frame in it
    When the user selects menu Table-)Insert-)Table
    Then the 'Create Table' dialog pops up
    When the user checks the 'Column Header' check box
    And changes Columns and Rows to '5'
    Then the changes are applied successfully
    When the user checks 'Repeats at the top of each page'
    And changes 'The first (n) rows' to 2
    Then the changes are applied successfully
    When the user clicks the OK button
    Then the 'Create Table' dialog closes and the table is created in the Frame successfully
    When the user inputs some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When the user performs Undo/Redo some times
    Then Undo/Redo works correctly
