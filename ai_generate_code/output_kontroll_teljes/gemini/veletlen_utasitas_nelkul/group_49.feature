# Csoport: 49
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Data validity preservation after moving rows or columns

Scenario: Drag and move data from row or column header bar
Given I launch the application and create a spreadsheet document
And I input data into cells
And I create validity settings for the cells
When I drag and move a row or column containing validity cells to another position
Then the selected row or column is moved to the position correctly
And I undo the move operation
Then the undo is successful
And I redo the move operation
Then the redo is successful
When I drag and move several rows or columns with validity cells to another position
Then the selected rows or columns are moved to the position correctly
And I undo the move operation
Then the undo is successful
And I redo the move operation
Then the redo is successful

Feature: Footnotes and Endnotes CustomMark support

Scenario: Check OOXML support with feature Footnotes and Endnotes CustomMark
Given I have the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx
When I open the document in AOO
Then it can be opened successfully
And the bookmark as cross reference displays the same between MS Word and AOO Writer
