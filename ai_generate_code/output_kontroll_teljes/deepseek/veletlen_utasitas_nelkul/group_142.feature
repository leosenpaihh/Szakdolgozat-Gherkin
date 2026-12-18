# Csoport: 142
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Underline settings for pure text

  Scenario: Set underline style and color for pure text and verify persistence
    Given AOO is open
    When I create a new writer document
    Then the new document is created successfully
    When I input some text and set underline with line style DOUBLE and line color
    Then the setting is successful
    When I repeat step 2 for 18 times and set line styles WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    Then the setting is successful
    When I save to odt, close and reopen to check the underline setting
    Then the underline setting is the same as in step 2 and 3
    When I save to doc, close and reopen to check the underline setting
    Then the underline setting is the same as in step 2 and 3
    When I close AOO
    Then AOO closes successfully

Feature: Nested table copy row to other row

  Scenario: Copy and paste rows in nested table
    Given I create a new text document
    When I create a table, create another table in a cell, input some data in inner table, and format the table
    And I select row(s) in inner table and copy
    And I put cursor in first cell in another row in the inner table and paste
    Then these rows are pasted successfully
    When I undo and redo
    Then undo and redo is successful
    When I put cursor in first cell in last row in the inner table and paste
    Then these rows are pasted successfully
    When I undo and redo
    Then undo and redo is successful
    When I put cursor in middle cell in the inner table and paste
    Then the data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them
    When I undo and redo
    Then undo and redo is successful

Feature: OOXML MS Excel text wrapping in cell style

  Scenario: Check text wrapping in cell style between MS Excel and AOO Calc
    Given I open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn in MS Excel 2007
    When I open it in AOO
    Then it can be opened successfully
    When I check the cell's text wrapping in step 1 and step 2
    Then it displays the same between MS Excel and AOO Calc

Feature: OOXML MS PowerPoint fold basic emphasis animation effect

  Scenario: Check fold basic emphasis animation effect between MS PowerPoint and AOO Impress
    Given I open the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx from svn in MS PowerPoint 2007
    And I play it by main menu or press F5 and see animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

Feature: AutoText add the same path

  Scenario: Verify adding the same path to AutoText
    Given I create a new SW
    When I select menu Edit - Auto Text
    Then the Auto Text dialog pops up
    When I click Path button
    Then the Select Paths dialog pops up
    When I click Add button, select a path, named path1, OK
    Then the path1 is added to the list
    When I click OK and click the Path button
    Then the path1 exists in the list
    When I click Add button and add the same path, OK
    Then an information dialog pops up
    When I click OK button
    Then the path is not added to the list repeatedly
    When I click OK and reopen Select Paths dialog
    Then the path is not added to the list repeatedly

Feature: Meta character for Spreadsheet regular expression HLOOKUP

  Scenario: Check meta characters with HLOOKUP formula
    Given I launch AOO application
    Then AOO launched successfully
    When I open ods sample file with AOO
    Then sample file should be loaded successfully
    When I check actual results
    Then formulas with wildcard '*', '?', '^', '$', '+', '.', '\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result
    When I save the sample file as Excel file
    Then it is not supported
