# Csoport: 57
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Table Creation with Column Headers and Advanced Options

  Background:
    Given a new Text Document

  Scenario Outline: Create table with specific configurations
    Given a new <container> is created
    When I select menu Table then Insert then Table
    Then the Create Table dialog pops up
    And I check Column Header
    And I change Columns and Rows to 5
    And I check <advanced_option>
    And I change The first n rows to 2
    And I click OK button
    Then the Create Table dialog closes and the table is created in the <container>
    And I input strings in the first two rows
    Then the strings have Bold style and Center alignment
    And I perform Undo and Redo operations
    And the Undo and Redo operations function correctly

    Examples:
      | container | advanced_option             |
      | Section   | Repeats at the top of each page |
      | Frame     | Repeats at the top of each page |

  Scenario: Create table with Don't split table option
    When I select menu Table then Insert then Table
    Then the Create Table dialog pops up
    And I check Column Header
    And I change Columns and Rows to 5
    And I check Don't split table
    And I change The first n rows to 2
    And I click OK button
    Then the Create Table dialog closes and the table is created successfully
    And I input strings in the first two rows
    Then the strings have Bold style and Center alignment
    And I perform Undo and Redo operations
    And I move the table to the bottom of the page
    And I input content in the third row to exceed the current page
    Then the entire table is moved to the next page successfully
    And I perform Undo and Redo operations
    And the Undo and Redo operations function correctly
