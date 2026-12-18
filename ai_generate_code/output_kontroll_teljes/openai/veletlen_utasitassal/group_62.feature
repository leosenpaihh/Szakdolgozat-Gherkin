# Csoport: 62
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-352_1M_Rows_Data-Subtotals.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Subtotals and Table Creation

  Background:
    Given I have a spreadsheet open

  Scenario Outline: Calculate subtotals in a specified range
    Given I input data into a range of cells from row <start_row> to <end_row>
    When I click on 'Data -) Subtotals'
    Then the 'Subtotals' dialog appears
    When I select "<group_by_column>" in the 'Group By' box
    And I select the check boxes for the columns containing the values to subtotal in the 'Calculate subtotals for' box
    And I select "<function>" in the 'Use function' box
    And I click the 'OK' button
    Then the subtotal result is displayed in hierarchy according to the group options

  Examples:
    | start_row | end_row | group_by_column | function   |
    | 1048560   | 1048570 | <column_name>   | <function_name> |

  Scenario: Create a table with column header in a frame
    Given I create a new text document and then create a new frame in it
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
    When I undo/redo several times
    Then the undo/redo is performed correctly
