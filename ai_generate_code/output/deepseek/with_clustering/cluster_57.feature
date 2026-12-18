# Cluster: 57
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Create Table with Column Header and Split Settings

  Scenario: Create a table with column header in a section
    Given a new text document with a section
    When the user selects Table - Insert - Table...
    Then the Create Table dialog pops up
    When the user checks Column Header
    And changes Columns and Rows to 5
    And checks Repeats at the top of each page
    And changes The first (n) rows to 2
    And clicks OK
    Then the Create Table dialog closes and the table is created in the section
    When the user inputs a string in the first two rows
    Then the string style is Bold and alignment is Center
    When the user performs undo and redo several times
    Then undo and redo work correctly

  Scenario: Create a table with column header in a frame
    Given a new text document with a frame
    When the user selects Table - Insert - Table...
    Then the Create Table dialog pops up
    When the user checks Column Header
    And changes Columns and Rows to 5
    And checks Repeats at the top of each page
    And changes The first (n) rows to 2
    And clicks OK
    Then the Create Table dialog closes and the table is created in the frame
    When the user inputs a string in the first two rows
    Then the string style is Bold and alignment is Center
    When the user performs undo and redo several times
    Then undo and redo work correctly

  Scenario: Create a table with Don't split table
    Given a new text document
    When the user selects Table - Insert - Table...
    Then the Create Table dialog pops up
    When the user checks Column Header
    And changes Columns and Rows to 5
    And checks Don't split table
    And changes The first (n) rows to 2
    And clicks OK
    Then the Create Table dialog closes and the table is created
    When the user inputs a string in the first two rows
    Then the string style is Bold and alignment is Center
    When the user performs undo and redo several times
    Then undo and redo work correctly
    When the user moves the table to the bottom of the page
    And inputs more string in the third row to exceed the current page
    Then the entire page is moved to the next page
    When the user performs undo and redo several times
    Then undo and redo work correctly