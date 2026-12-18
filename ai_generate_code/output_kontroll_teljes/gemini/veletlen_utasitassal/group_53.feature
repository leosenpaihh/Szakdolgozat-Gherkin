# Csoport: 53
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: Apache OpenOffice Animation and Table Functionality

  Scenario: Verify Red Color Teeter Basic Emphasis Animation in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx is retrieved from the SVN repository
    When the document is opened in AOO
    Then the document should open successfully
    And the animation effect should display the same in AOO Impress as in MS PowerPoint 2007

  Scenario: Create a table with column headers in a section
    Given a new text document is created
    And a new section is inserted in the document
    When the user opens the Create Table dialog
    And the user selects the Column Header check box
    And the user sets Columns to 5 and Rows to 5
    And the user selects the Repeats at the top of each page check box
    And the user sets The first n rows to 2
    And the user clicks the OK button
    Then a table with column headers is created in the section
    When the user inputs strings in the first two rows
    Then the strings should have a Bold style and Center alignment
    When the user performs Undo and Redo operations
    Then the operations should be performed correctly
