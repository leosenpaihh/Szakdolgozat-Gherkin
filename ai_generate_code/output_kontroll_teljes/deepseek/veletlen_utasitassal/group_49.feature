# Csoport: 49
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Drag and move data and OOXML footnotes endnotes support

Scenario: Drag and move row or column with validity cells and undo redo
Given a spreadsheet document is created
When data is input into cells
And Data-Validity is clicked and validity is created for cells
Then all validity works correctly
When a row or column with validity cells is dragged and moved to another position
Then the selected row or column is moved to the position correctly
When Ctrl+Z or Edit-Undo is pressed
Then undo move row or column successfully
When Ctrl+Y or Edit-Redo is pressed
Then redo move row or column successfully
When several rows or columns with validity cells are dragged and moved to another position
Then the selected rows or columns are moved to the position correctly
When Ctrl+Z or Edit-Undo is pressed
Then undo move rows or columns successfully
When Ctrl+Y or Edit-Redo is pressed
Then redo move rows or columns successfully

Scenario: Check OOXML MS Word support with Footnotes and Endnotes CustomMark in AOO
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
When the sample document is opened in AOO
Then it can be opened successfully
When the bookmark as cross reference in step 1 and step 2 is checked
Then it displays the same between MS Word and AOO Writer
