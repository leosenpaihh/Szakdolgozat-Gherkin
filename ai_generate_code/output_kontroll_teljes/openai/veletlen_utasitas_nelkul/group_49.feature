# Csoport: 49
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-262_Drag_and_move_data_from_row_column_header_bar_-_validity_not_lost.html
# Teszt: AOOTest-1963_Footnotes_Endnotes_CustomMark.html

Feature: Drag and Move Data with Validity

  Background:
    Given the application is launched and a spreadsheet document is created

  Scenario: Moving valid cells
    When I input data into the cells
    And I click on Data -> Validity and create some validity for the cells
    Then I verify all validity works correctly
    When I drag and move a row/column with validity cells to another position
    Then I verify the selected row/column is moved to the position correctly
    When I press Ctrl+Z or click 'Edit -> Undo'
    Then I should successfully undo the 'move row/column'
    When I press Ctrl+Y or click 'Edit -> Redo'
    Then I should successfully redo the 'move row/column'

  Scenario: Moving multiple valid rows/columns
    When I drag and move several rows/columns with validity cells to another position
    Then I verify the selected rows/columns are moved to the position correctly
    When I press Ctrl+Z or click 'Edit -> Undo'
    Then I should successfully undo the 'move rows/columns'
    When I press Ctrl+Y or click 'Edit -> Redo'
    Then I should successfully redo the 'move rows/columns'

Feature: Check OOXML Support for Footnotes and Endnotes

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Footnotes and Endnotes in AOO
    When I open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn
    And I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference between steps
    Then it displays the same between MS Word and AOO Writer
