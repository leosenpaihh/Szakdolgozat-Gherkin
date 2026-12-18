# Csoport: 49
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Data Validity Drag and Move

  Scenario: Move row or column with validity data and verify undo redo
    Given Launch application and create a sc document
    And Input data into cells
    And Click Data->Validity and create some validity for cells
    When Drag and move a row/column with validity cells to another position
    Then Verify the selected row/column is moved to the position correctly
    When Press Ctrl+Z or Click Edit->Undo
    Then Undo move row/column successfully
    When Press Ctrl+Y or Click Edit->Redo
    Then Redo move row/column successfully
    When Drag and move several rows/columns with validity cells to another position
    Then Verify the selected rows/columns are moved to the position correctly
    When Press Ctrl+Z or Click Edit->Undo
    Then Undo move rows/columns successfully
    When Press Ctrl+Y or Click Edit->Redo
    Then Redo move rows/columns successfully

Feature: OOXML Footnotes and Endnotes CustomMark Support

  Scenario: Open and verify cross reference bookmark in MS Word 2007 sample document
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    When Open it in AOO
    Then It can be opened successfully
    When Check the bookmark as cross reference in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer
