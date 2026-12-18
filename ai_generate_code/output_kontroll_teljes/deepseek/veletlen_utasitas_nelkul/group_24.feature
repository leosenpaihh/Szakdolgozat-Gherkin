# Csoport: 24
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-692_Copy_row_to_another_table.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html

Feature: Animation Emphasis Basic Contrasting Color Effect

Scenario: Check OOXML MS PowerPoint support with feature Contrasting Color Basic Emphasis Animation Effect in AOO
Given Need apache.org account to get sample document
When Open the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect
Then Open it in AOO
And It can be opened successfully
When Play it by main menu(or press F5)
Then It displays same between MS PowerPoint and AOO Impress

Feature: Data Subtotals Options Sort Do not sort

Scenario: Subtotals options sort do not sort
Given Launch application
And Create a new spreadsheet document
And Insert some data for Subtotals
When Select the cell range that you want to calculate subtotals for
And Click 'Data-> Subtotals'
Then The 'Subtotal' dialog appears
And The current tab page is '1st Group'
And The combo box 'Group by' use the first column label as its default value
When In the 'Group by' combo box select a column label which will used to group the data
And In the 'Calculate subtotals for' box, select a check box of the column labels which contains numbers that you want to subtotal
And In the 'Use function' box, select the function 'Sum'
And Shift to tab page 'Options'
Then The tab page 'Options' appears
When Uncheck the check box 'pre-sort area according to groups'
Then All items below label 'Sort' are disabled
When Click 'OK' button
Then The subtotal result is displayed correctly
And The data only be grouped, do not be sorted

Feature: TOC Type Index of Tables

Scenario: Insert Index of Tables
Given New a SW
When Insert a table, change its name tb1, and add caption, c_tb1
And Do step 2 to insert other tables, using different name and caption content, say tb2, c_tb2
Then Several tables are inserted
When Select menu Insert->Indexes and Tables->Indexes and Tables... in Index/Table tab
Then Indexes and Tables dialog pops up
When Input a title, select Index of Tables from Type combo box
Then Create from section is changed
When Select References from Display, OK
Then Index of Tables is inserted
When Do step 4,5 to insert another Index of Tables
Then Index of Tables is inserted
When Do step 4,5 to insert another Index of Tables table
Then Index of Tables is inserted
When Do step 4,5 to insert another Index of Tables
Then Index of Tables is inserted

Feature: Copy row to another table

Scenario: Copy row to another table
Given New a Text Document
When Create a table, input some data in cells, and format the table
And Select row(s),copy
And Insert another table, make sure the column is less than the first, select a cell, paste
Then The data is pasted from the cell, the data beyond the second column are lost, and the table does not add column for them
When Undo/Redo
Then Successfully

Feature: Apply Numbering from menu

Scenario: Apply Numbering from menu
Given New a Text Document
And Input some paragraphs
When Move cursor in one paragraph, select menu Format->Bullets and Numbering in Numbering type tab
Then The Numbering style is applied to the paragraph
When Reopen Bullets and Numbering dialog, select another style, OK
Then The new Numbering style is applied to the paragraph
When Select multi paragraph, apply Numbering
Then The Numbering style is applied to the paragraphs
When Apply different Numbering to other paragraphs
Then The Numbering styles are applied to the paragraphs

Feature: Data Validity Criteria Time

Scenario: Data Validity Criteria Time
Given New a sc
And Select a cell range and click menu 'Data -> Validity'
And Select Criteria tab
When select 'Time' from 'Allow'
And select 'Error Alert' tab,check 'Show error message when invalid values are entered',input some messages in 'Error message',click ok
Then Validity dialog is closed
When Input '27:00' in the range,press 'Enter'
Then No message dialog
When Input '21:00' in the range,press 'Enter'
Then No message dialog
When Input 1.125 in the range,press 'Enter'
Then No message dialog
When Input 0.875 in the range,press 'Enter'
Then No message dialog
When Input '03:00:01' in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The time you input in step 8 is not accepted
When Input '20:59:59' in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The time you input in step 10 is not accepted
When Input 1.126 in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The number you input in step 12 is not accepted
When Input 0.874 in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The number you input in step 14 is not accepted
When Input letters in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The letters you input in step 16 is not accepted
When Input 24:00 in the range,press 'Enter'
Then No message dialog
When Input 12:00 in the range,press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The time you input in step 19 is not accepted
