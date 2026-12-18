# Csoport: 57
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Table Creation with Column Headers and Advanced Options

  Background:
    Given a new Text Document is created

  Scenario Outline: Create Table with specific options in various contexts
    Given a <container> is added to the document
    When I select Table menu and click Insert Table
    And I check 'Column Header'
    And I set Columns and Rows to '5'
    And I check '<special_option>'
    And I set 'The first (n) rows' to '2'
    And I click OK
    Then the table is created in the <container> successfully
    And inputting text in the first two rows results in Bold style and Center alignment
    And Undo and Redo operations function correctly

    Examples:
      | container | special_option            |
      | Section   | Repeats at the top of each page |
      | Frame     | Repeats at the top of each page |

  Scenario: Create Table with Don't split table option
    When I select Table menu and click Insert Table
    And I check 'Column Header'
    And I set Columns and Rows to '5'
    And I check 'Don't split table'
    And I set 'The first (n) rows' to '2'
    And I click OK
    Then the table is created successfully
    And inputting text in the first two rows results in Bold style and Center alignment
    And Undo and Redo operations function correctly
    When I move the table to the bottom of the page
    And I input enough content in the third row to exceed page capacity
    Then the entire table is moved to the next page successfully
    And Undo and Redo operations function correctly
