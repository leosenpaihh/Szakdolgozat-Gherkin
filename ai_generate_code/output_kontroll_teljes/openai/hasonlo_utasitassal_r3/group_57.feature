# Csoport: 57
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Create Table with Column Header and Don't Split Table

  Background:
    Given New a Text Document

  Scenario Outline: Create Table with options
    When Select menu Table-)Insert-)Table...
    Then "'Create Table' dialog pops up"
    And Check on '<option1>' check box
    And Change Columns and Rows to '5'
    Then '<change1>'
    And Check on '<option2>'
    And Change the 'The first (n) rows' to 2
    Then '<change2>'
    And Click OK button
    Then "'Create Table' dialog closed and the table was created successfully"
    And Input some string in the first two rows
    Then "The string's style is 'Bold' and the alignment is 'Center'"
    And Undo/Redo some times
    Then 'Undo/Redo correctly'
    And Move the Table to the bottom of the page
    And Input more string in the third rows to let the page cannot contain it in the current page.
    Then 'The entire page was moved to the next page successfully.'
    And Undo/Redo some times
    Then 'Undo/Redo correctly'
    
  Examples:
    | option1              | change1         | option2                         | change2         |
    | 'Column Header'      | 'Change successfully' | 'Repeats at the top of each page' | 'Change successfully' |
    | 'Column Header'      | 'Change successfully' | 'Don't split table'             | 'Change successfully' |
    | 'Column Header'      | 'Change successfully' | 'Repeats at the top of each page' | 'Change successfully' |
