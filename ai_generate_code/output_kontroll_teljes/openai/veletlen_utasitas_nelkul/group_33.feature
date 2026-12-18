# Csoport: 33
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-1780_Column_Break.html

Feature: Table Content Vertical Alignment

  Background:
    Given Open Aoo

  Scenario: Set table content vertical alignment
    When New a text document
    Then new successfully
    When insert a table and set table content vertical alignment as bottom
    Then setting successfully
    When repeat step 2 for 2 times, and set table content vertical alignment as center, top
    Then setting successfully
    When save to odt, close and reopen to check the table vertical alignment
    Then same with step 2 & 3
    When save to doc, close and reopen to check the table vertical alignment
    Then same with step 2 & 3
    When close AOO
    Then close successfully

Feature: Column Break Support in OOXML

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML (MS Word) support with feature Column break in AOO
    When Open the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx in MS Word 2007
    Then 
    When Open it in AOO
    Then It can be opened successfully
    When Check the column in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer
