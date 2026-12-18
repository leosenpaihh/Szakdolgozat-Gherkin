# Csoport: 49
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Data Validity and Movement

  Background:
    Given the application is launched
    And a SC document is created

  Scenario Outline: Drag and move rows/columns with validity cells
    When "<action>"
    Then "<expected_result>"

    Examples:
      | action                                                                                     | expected_result                                                     |
      | Input data into cells.                                                                    | ""                                                                |
      | Click Data-)Validity and create some validity for cells:                                 | Verify all validity works correctly.                               |
      | Drag and move a row/column with validity cells to another position.                      | Verify the selected row/column is moved to the position correctly. |
      | Press Ctrl+Z or (Click 'Edit-)Undo')                                                    | Undo 'move row/column' successfully.                              |
      | Press Ctrl+Y or (Click 'Edit-)Redo')                                                    | Redo 'move row/column' successfully.                              |
      | Drag and move several rows/columns with validity cells to another position.              | Verify the selected rows/columns are moved to the position correctly. |
      | Press Ctrl+Z or (Click 'Edit-)Undo')                                                    | Undo 'move rows/columns' successfully.                           |
      | Press Ctrl+Y or (Click 'Edit-)Redo')                                                    | Redo 'move rows/columns' successfully.                           |

Feature: Footnotes and Endnotes Custom Mark Support

  Background:
    Given the sample document is obtained from svn
    And the document requires an apache.org account to access

  Scenario: Check OOXML support with Footnotes and Endnotes
    When "Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007"
    Then "It can be opened successfully"
  
    When "Open it in AOO"
    Then "Check the bookmark as cross reference in step 1 and step 2"
    
    Then "It displays same between MS Word and AOO Writer"
