# Csoport: 33
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-1780_Column_Break.html

Feature: Table content vertical alignment and column break support

Scenario: Set table content vertical alignment and verify after save and reopen
  Given Open Aoo
  When New a text document
  Then new succesfully
  When insert a table and set table content vertical alignment as bottom
  Then setting sussessfully
  When repeat step 2 for 2 times,and set table content vertical alignment as center,top
  Then setting successfully
  When save to odt,close and reopen to check the table vertical alignment
  Then same with step2&3
  When save to doc,close and reopen to check the table vertical alignment
  Then same with step 2&3
  When close AOO
  Then close successfully

Scenario: Check OOXML MS Word support with feature Column break in AOO
  Given Need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSW_Break_ColumnBreak0000.docx from svn in MS Word 2007
  And Open it in AOO
  Then It can be opened successfully
  When Check the column in step 1 and step 2, to see display in step 2 is the same with display in step 1
  Then It displays same between MS Word and AOO Writer
