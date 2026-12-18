# Csoport: 47
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1781_Page_Break.html
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html

Feature: OOXML Support in AOO

  Background: 
    Given the user has an apache.org account to access sample documents

  Scenario: Check OOXML support with feature Page break in AOO
    Given the user opens the sample document "FFCMS2007FFCSW_Break_PageBreak0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/column_break" in MS Word 2007
    When the user opens it in AOO
    Then it can be opened successfully
    And the display in step 1 and step 2 is the same

  Scenario: Check OOXML support with feature text shrink to fit in Cell Style in AOO
    Given the user opens the sample document "MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/" in MS Excel 2007
    When the user opens it in AOO
    Then it can be opened successfully
    And the display of text in Cell A1, B1, C1 in step 1 and step 2 is the same

  Scenario: Nested table copy row to inner table
    Given the user creates a new Text Document
    When the user creates a table, inputs some data in cells, and formats the table
    And the user selects row(s) and copies them
    And the user inserts another table in a cell and pastes into a cell in the inner table
    Then the data is pasted from the cell, and the inner table does not add columns for lost data
    And the user performs undo/redo successfully
