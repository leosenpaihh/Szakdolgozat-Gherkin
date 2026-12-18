# Csoport: 166
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Apache OpenOffice Writer Table Operations

Background:
Given Open AOO

Scenario: AOOTest-101 Table border spacing to content
Given New a writer document
When insert a table,set all table cell border spacing to content
And save to odt,close and reopen to check the table cell border spacing to content
And save to doc,close and reopen to check the table cell spacing to content
Then close AOO

Scenario: AOOTest-104 Table insert break
Given New a writer document
When Insert a table,and insert column break after table
And repeat step 2 for 12 times,and insert break as column_before,page_before,page_after,page_before&split_keep together,page_endnote_before,page_envelop_before,page_firstpage_before,page_footnote_before,
And save to odt,close and reopen to check the inserted break for table
And save to doc,close and reopen to chekc the inserted break for table
Then close AOO

Scenario: AOOTest-180 Pure text insert in table
Given new a writer document
When insert a table and input some text in table cell
And save to odt ,close and reopen to check the text in table
And save to doc,close and reopen to check the text in table
Then close AOO

Scenario: AOOTest-100 Table cell protect
Given New a writer document
When insert a table,and set all table cell protect
And save to odt,close and reopen to check the table cell protect setting
And save to doc,close and reopen to check the table cell protect setting
Then close AOO
