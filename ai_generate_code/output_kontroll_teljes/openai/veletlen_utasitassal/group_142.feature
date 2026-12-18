# Csoport: 142
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Pure Text Underline and Formatting

  Background:
    Given I open AOO

  Scenario Outline: Test underline and underline color for pure text
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set underline with the line style <line_style> and line color
    Then the setting should be successful
    When I repeat the step for the line styles <line_styles>
    Then the setting should be successful
    When I save to <file_type> and close the document
    And I reopen the document to check the underline setting
    Then the underline setting should be the same with the previous settings
    And I close AOO

  Examples:
    | line_style      | line_styles                                                                 |
    | DOUBLE          | WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE                                           |
    | <empty>        | <empty>                                                                      |
    | <empty>        | <empty>                                                                      |

Feature: Nested Table Row Copying

  Background:
    Given I open AOO

  Scenario: Copy and paste rows in nested tables
    When I create a new text document
    And I create a table, create another table in a cell, input some data in the inner table, and format the table
    When I select row(s) from the inner table and copy them
    And I paste in the first cell of another row in the inner table
    Then the rows should be pasted successfully
    When I perform undo/redo
    Then it should be successful
    And I paste in the first cell of the last row in the inner table
    Then the rows should be pasted successfully
    When I perform undo/redo
    Then it should be successful
    And I paste in the middle cell in the inner table
    Then the data should be pasted, but data beyond the column are lost

Feature: Text Wrapping in Cell Style

  Background:
    Given I have an Apache.org account to get a sample document

  Scenario: Check OOXML support for text wrapping
    When I open the sample document "MS2007FFCSC_CellStyle_TextWrapping.xlsx" in MS Excel 2007
    Then it should be opened successfully
    When I open the same document in AOO
    Then it should be opened successfully
    When I check the Cell's text wrapping in both applications
    Then it should display the same

Feature: Animation Emphasis Effect

  Background:
    Given I have an Apache.org account to get a sample document

  Scenario: Check OOXML support for Fold Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fold0010.pptx" in MS PowerPoint 2007
    And I play the animation
    Then I should see the animation effect
    When I open the same document in AOO
    Then it should be opened successfully
    When I play the animation in AOO
    Then it should display the same as in MS PowerPoint

Feature: Auto Text Functionality

  Scenario: Verify the basic function of Auto Text
    When I create a new SW
    And I select the menu Edit -> Auto Text
    Then the Auto Text dialog should pop up
    When I click the Path button
    Then the Select Paths dialog should pop up
    When I click the Add button, select a path, and name it path1
    Then path1 should be added to the list
    When I click OK and click the Path button
    Then path1 should exist in the list
    When I click the Add button, add the same path
    Then an information dialog should pop up
    When I click OK
    Then the path should not be added to the list repeatedly
    When I reopen the Select Paths dialog
    Then the path should not be added to the list repeatedly

Feature: Regular Expression Meta Characters in Spreadsheet

  Scenario: Meta character for Spreadsheet regular expression testing
    Given I launch AOO
    Then AOO should launch successfully
    When I open the ods sample file
    Then the sample file should be loaded successfully
    When I check actual results
    Then formulas with wildcard characters should work correctly
    When I save the sample file as an Excel file
    Then it should not be supported
