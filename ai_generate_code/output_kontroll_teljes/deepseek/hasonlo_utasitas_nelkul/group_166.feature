# Csoport: 166
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table formatting and insertion tests

  Scenario: AOOTest-101 Table border spacing to content
    Given Open AOO
    When New a writer document
    Then New successfully
    When insert a table,set all table cell border spacing to content
    Then setting successfully
    When save to odt,close and reopen to check the table cell border spacing to content
    Then setting as step2
    When save to doc,close and reopen to check the table cell spacing to content
    Then setting as step 2
    When close AOO
    Then close successfully

  Scenario: AOOTest-104 Insert break for table
    Given Open AOO
    When New a writer document
    Then new successfully
    When Insert a table,and insert column break after table
    Then setting successfully
    When repeat step 2 for 12 times,and insert break as column_before,page_before,page_after,page_before&split_keep together,page_endnote_before,page_envelop_before,page_firstpage_before,page_footnote_before
    Then setting successfully
    When save to odt,close and reopen to check the inserted break for table
    Then same with step2&3
    When save to doc,close and reopen to chekc the inserted break for table
    Then same with step2&3
    When close AOO
    Then close successfully

  Scenario: AOOTest-180 Insert text in table
    Given open AOO
    When new a writer document
    Then new successfully
    When insert a table and input some text in table cell
    Then setting successfully
    When save to odt ,close and reopen to check the text in table
    Then same with setting in step 2
    When save to doc,close and reopen to check the text in table
    Then same with setting in step 2
    When close AOO
    Then close successfully

  Scenario: AOOTest-100 Table cell protect
    Given Open AOO
    When New a writer document
    Then New successfully
    When insert a table,and set all table cell protect
    Then setting successfully
    When save to odt,close and reopen to check the table cell protect setting
    Then setting as step2
    When save to doc,close and reopen to check the table cell protect setting
    Then setting as step 2
    When close AOO
    Then close successfully
