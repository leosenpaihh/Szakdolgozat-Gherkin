# Csoport: 33
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-1780_Column_Break.html

Feature: Table content vertical alignment and Column break support

  Scenario: AOOTest-103 Table content vertical alignment
    Given I open AOO
    When I create a new text document
    And I insert a table and set table content vertical alignment as bottom
    And I repeat step 2 for 2 times, and set table content vertical alignment as center, top
    And I save to odt, close and reopen to check the table vertical alignment
    And I save to doc, close and reopen to check the table vertical alignment
    Then the table content vertical alignment should be set successfully
    And I close AOO

  Scenario: AOOTest-1780 Column break support
    Given I have a sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx
    When I open the sample document in MS Word 2007
    And I open it in AOO
    Then the column display in AOO should be the same as in MS Word 2007
