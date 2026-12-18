# Csoport: 62
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Spreadsheet Subtotals and Frame Table Creation

  Scenario: AOOTest-352 Subtotals on a range near the bottom of the sheet
    Given the file "AOOTest-352_1M_Rows_Data-Subtotals.html" is open
    And data is input into a range of cells from row 1048560 to 1048570
    And the first row of the range is column labels
    When the area in the sheet that is to be calculated for subtotals is selected
    And "Data -) Subtotals" is clicked
    Then the "Subtotals" dialog appears
    When the column to add subtotals to is selected in the "Group By" box
    And the check boxes for the columns containing the values to subtotal are selected in the "Calculate subtotals for" box
    And the function to calculate the subtotals is selected in the "Use function" box
    And the "OK" button is clicked
    Then the subtotal result is displayed in hierarchy according to the group options

  Scenario: AOOTest-695 Create a table with column header in a frame
    Given a new Text Document is created and a new frame is created in it
    When the menu "Table-)Insert-)Table..." is selected
    Then the "Create Table" dialog pops up
    When the "Column Header" check box is checked
    And Columns and Rows are changed to "5"
    Then the change is successful
    When "Repeats at the top of each page" is checked
    And "The first (n) rows" is changed to 2
    Then the change is successful
    When the OK button is clicked
    Then the "Create Table" dialog is closed and the table is created in the Frame successfully
    When some string is input in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    When Undo/Redo is performed some times
    Then Undo/Redo works correctly
