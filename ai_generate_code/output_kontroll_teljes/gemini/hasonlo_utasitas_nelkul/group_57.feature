# Csoport: 57
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Table Creation with Advanced Settings

  Scenario: Create Table with Column Header in Section
    Given I have a new text document
    And I have created a new section
    When I select Table, Insert, Table
    Then the Create Table dialog pops up
    When I check Column Header
    And I set Columns to 5 and Rows to 5
    And I check Repeats at the top of each page
    And I set The first n rows to 2
    And I click OK
    Then the Create Table dialog closes and the table is created in the section
    When I input text in the first two rows
    Then the text style is Bold and alignment is Center
    When I perform undo and redo
    Then it undoes and redoes correctly

  Scenario: Create Table with Dont split table
    Given I have a new text document
    When I select Table, Insert, Table
    Then the Create Table dialog pops up
    When I check Column Header
    And I set Columns to 5 and Rows to 5
    And I check Don't split table
    And I set The first n rows to 2
    And I click OK
    Then the Create Table dialog closes and the table is created successfully
    When I input text in the first two rows
    Then the text style is Bold and alignment is Center
    When I perform undo and redo
    Then it undoes and redoes correctly
    And I move the table to the bottom of the page
    And I input text in the third row to exceed page content
    Then the entire table is moved to the next page
    When I perform undo and redo
    Then it undoes and redoes correctly

  Scenario: Create Table with Column Header in Frame
    Given I have a new text document
    And I have created a new frame
    When I select Table, Insert, Table
    Then the Create Table dialog pops up
    When I check Column Header
    And I set Columns to 5 and Rows to 5
    And I check Repeats at the top of each page
    And I set The first n rows to 2
    And I click OK
    Then the Create Table dialog closes and the table is created in the frame
    When I input text in the first two rows
    Then the text style is Bold and alignment is Center
    When I perform undo and redo
    Then it undoes and redoes correctly
