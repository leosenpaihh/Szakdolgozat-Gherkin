# Csoport: 57
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Table Creation with Header and Split Options

  Scenario Outline: Create a table with column header and repeat settings in <container>
    Given a new Text Document with a new <container>
    When the user selects menu Table->Insert->Table...
    Then the 'Create Table' dialog pops up
    When the user checks the 'Column Header' check box
    And the user changes Columns and Rows to '5'
    Then the change is successful
    When the user checks 'Repeats at the top of each page'
    And the user changes 'The first (n) rows' to 2
    Then the change is successful
    When the user clicks OK
    Then the 'Create Table' dialog is closed and the table is created in the <container> successfully
    When the user inputs some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When the user performs Undo/Redo some times
    Then Undo/Redo works correctly

    Examples:
      | container |
      | Section   |
      | Frame     |

  Scenario: Create a table with Don't split table option
    Given a new Text Document
    When the user selects menu Table->Insert->Table...
    Then the 'Create Table' dialog pops up
    When the user checks the 'Column Header' check box
    And the user changes Columns and Rows to '5'
    Then the change is successful
    When the user checks "Don't split table"
    And the user changes 'The first (n) rows' to 2
    Then the change is successful
    When the user clicks OK
    Then the 'Create Table' dialog is closed and the table is created successfully
    When the user inputs some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When the user performs Undo/Redo some times
    Then Undo/Redo works correctly
    When the user moves the Table to the bottom of the page
    And the user inputs more string in the third row so the page cannot contain it
    Then the entire page is moved to the next page successfully
    When the user performs Undo/Redo some times
    Then Undo/Redo works correctly
