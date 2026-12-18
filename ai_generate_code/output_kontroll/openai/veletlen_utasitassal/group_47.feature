# Csoport: 47
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1781_Page_Break.html
# Teszt: AOOTest-1791_TextShrinkToFit.html
# Teszt: AOOTest-705_Nested_Table_-_Copy_row_to_inner_table.html

Feature: Check OOXML and Table Features in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify the OOXML feature support in AOO
    When I open the sample document "<sample_document>" in "<application>" 
    Then it can be opened successfully
    And I check the display of "<element>" in both "<application>" and AOO
    Then it displays the same between "<application>" and AOO

    Examples:
      | sample_document                                                | application | element                  |
      | FFCMS2007FFCSW_Break_PageBreak0000.docx                     | MS Word 2007 | page in step 1 and step 2 |
      | MS2007FFCSC_CellStyle_TextShrinkToFit.xlsx                   | MS Excel 2007 | Cell A1, B1, C1's text    |

  Scenario: Copy row to inner table
    Given I create a new Text Document
    And I create a table, input some data in cells, and format the table
    When I select row(s) and copy
    And I insert another table in a cell
    And I select a cell in the inner table and paste
    Then the data is pasted from the cell, the data beyond the inner table column are lost, and the inner table does not add column for them
    And I perform Undo/Redo
    Then it is successful
