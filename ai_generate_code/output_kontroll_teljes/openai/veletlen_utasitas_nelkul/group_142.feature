# Csoport: 142
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Test various functionalities of AOO

  Background:
    Given open AOO

  Scenario: Test underline and underline color for pure text
    When new a writer document
    Then new successfully
    And input some text, and set underline with the line style DOUBLE, and line color
    Then setting successfully
    And repeat step 2 for 18 times, and set line style WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    Then setting successfully
    And save to odt, close and reopen to check the underline setting
    Then same with setting in step 2 & 3
    And save to doc, close and reopen to check the underline setting
    Then same with setting in step 2 & 3
    And close AOO
    Then close successfully

  Scenario: Copy row from one nested table to another
    When New a Text Document
    Then
    And Create a table, create another table in a cell, input some data in inner table, and format the table
    Then
    And For inner table, select row(s), copy
    Then
    And Put cursor in first cell in another row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo
    Then Successfully
    And Put cursor in first cell in last row in the inner table, paste
    Then These rows are pasted successfully
    And Undo/Redo
    Then Successfully
    And Put cursor in middle cell in the inner table, paste
    Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
    And Undo/Redo
    Then Successfully

  Scenario: Check text wrapping feature in Cell Style
    Given Need apache.org account to get sample document
    When Open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn in MS Excel 2007
    Then 
    And Open it in AOO
    Then It can be opened successfully
    And Check the Cell's text wrapping in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Excel and AOO Calc

  Scenario: Check Fold Basic Emphasis Animation Effect
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx from svn in MS PowerPoint 2007
    Then 
    And Play it by main menu (or press F5)
    And See animation effect
    When Open it in AOO
    Then It can be opened successfully
    And Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Verify Auto Text functionality
    When New a SW
    Then 
    And Select menu Edit - Auto Text
    Then The Auto Text dialog pops up
    And Click Path button
    Then The Select Paths dialog pops up
    And Click Add button, select a path, named path1, OK
    Then The path1 is added to the list
    And Click OK, and click the Path button
    Then The path1 exists in the list
    And Click Add button, add the same path, OK
    Then An information dialog pops up
    And Click OK button
    Then The path is not added to the list repeatedly
    And Click OK and reopen Select Paths dialog
    Then The path is not added to the list repeatedly

  Scenario: Test regular expressions in Spreadsheet
    Given Meta character for Spreadsheet regular expression, '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}'
    And sample file :
    When Launch AOO application
    Then AOO launched successfully
    And Open ods sample file with AOO
    Then Sample file should be loaded successfully
    And Check actual results
    Then Formulas with wildcard '*', '?', '^', '$', '+', '.', '\\', '(', '(', '{', '|', ')', ')', '}' can work correctly as expected result.
    And Save the sample file as Excel file
    Then Not support
