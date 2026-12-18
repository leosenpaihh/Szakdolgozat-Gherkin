# Csoport: 142
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Pure Text Underline Formatting

Scenario: Test set underline and underline color for pure text
Given open AOO
And new a writer document
When input some text,and set underline with the line style_DOUBLE,and line color
And repeat step 2 for 18 times,and set line style WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE,
Then save to odt,close and reopen to check the underline setting
And save to doc,close and reopen to check the underline setting
And close AOO

Feature: Nested Table Copy Row

Scenario: Copy row to other row in nested table
Given New a Text Document
And Create a table, create another table in a cell,input some data in inner table, and format the table
When For inner table, select row(s),copy
And Put cursor in first cell in another row in the inner table ,paste
Then These rows are pasted successfully
And Undo/Redo 
And Put cursor in first cell in last row in the inner table ,paste
Then These rows are pasted successfully
And Undo/Redo 
And Put cursor in middle cell in the inner table, paste
Then The data is pasted from the cell, the data beyond the column are lost, the inner table does not add column for them.
And Undo/Redo 

Feature: Text Wrapping in OOXML

Scenario: Check OOXML MS Excel support with feature text wrapping in Cell Style
Given Open the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx from svn in MS Excel 2007
When Open it in AOO
Then It can be opened successfully
And Check the Cell's text wrapping in step 1 and step 2, to see display in step 2 is the same with display in step 1
And It displays same between MS Excel and AOO Calc

Feature: Animation Emphasis Basic Fold Effect

Scenario: Check OOXML MS PowerPoint support with feature Fold Basic Emphasis Animation Effect
Given Open the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx from svn in MS PowerPoint 2007
And Play it by main menu or press F5
When Open it in AOO
Then It can be opened successfully
And Play it by main menu or press F5
And It displays same between MS PowerPoint and AOO Impress

Feature: Auto Text Path Management

Scenario: Add the same path to Auto Text
Given New a SW
When Select menu Edit-)Auto Text
Then The Auto Text dialog pops up
When Click Path button
Then The Select Paths dialog pops up
When Click Add button,select a path,named path1,OK
Then The path1 is added to the list
When Click OK,and click the Path button
Then The path1 exists in the list
When Click Add button,add the same path,OK
Then An information dialog pops up
When Click OK button
Then The path is not added to the list repeatedly
When Click OK and reopen Select Paths dialog
Then The path is not added to the list repeatedly

Feature: Spreadsheet Regular Expression HLOOKUP

Scenario: Verify meta characters for Spreadsheet regular expression HLOOKUP
Given Launch AOO application
When Open ods sample file with AOO
Then Sample file should be loaded successfully
And Check actual results
And Formulas with wildcard *, ?, ^, $, +, ., \, (, (, {, |, ), ), } can work correctly as expected result
And Save the sample file as Excel file
Then Not support
