# Cluster: 166
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 166

# Source: AOOTest-101_Table-TableBorderSpacingtoContent.html
    Scenario: AOOTest-101 Table-TableBorderSpacingtoContent
        Given New a writer document
        When insert a table,set all table cell border spacing to content
        When save to odt,close and reopen to check the table cell border spacing to content
        When save to doc,close and reopen to check the table cell spacing to content
        When close AOO
        Then close successfully

# Source: AOOTest-104_Table-Insert_Break.html
    Scenario: AOOTest-104 Table-Insert Break
        Given New a writer document
        When Insert a table,and insert column break after table
        When repeat step 2 for 12 times,and insert break as column_before,page_before,page_after,page_before&split_keep together,page_endnote_before,page_envelop_before,page_firstpage_before,page_footnote_before,
        When save to odt,close and reopen to check the inserted break for table
        When save to doc,close and reopen to chekc the inserted break for table
        When close AOO
        Then close successfully

# Source: AOOTest-180_PureText-Insert_in_Table.html
    Scenario: AOOTest-180 PureText-Insert in Table
        Given new a writer document
        When insert a table and input some text in table cell
        When save to odt ,close and reopen to check the text in table
        When save to doc,close and reopen to check the text in table
        When close AOO
        Then close successfully

# Source: AOOTest-100_Table-Cell_Protect.html
    Scenario: AOOTest-100 Table-Cell Protect
        Given New a writer document
        When insert a table,and set all table cell protect
        When save to odt,close and reopen to check the table cell protect setting
        When save to doc,close and reopen to check the table cell protect setting
        When close AOO
        Then close successfully
