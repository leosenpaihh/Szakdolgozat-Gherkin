# Cluster: 166
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-101_Table-TableBorderSpacingtoContent.html
Feature: Test set table border spacing to content

Scenario: Set table border spacing to content and verify after saving and reopening in ODT and DOC formats
  Given Open Aoo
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

# Source: AOOTest-104_Table-Insert_Break.html
Feature: Insert break for table

  Scenario: Insert break for table and verify after saving and reopening
    Given Open AOO
    When New a writer document
    Then new successfully
    When Insert a table,and insert column break after table
    Then setting successfully
    When repeat step 2 for 12 times,and insert break as column_before,page_before,page_after,page_before&split_keep together,page_endnote_before,page_envelop_before,page_firstpage_before,page_footnote_before,
    Then setting successfully
    When save to odt,close and reopen to check the inserted break for table
    Then same with step2&3
    When save to doc,close and reopen to chekc the inserted break for table
    Then same with step2&3
    When close AOO
    Then close successfully

# Source: AOOTest-180_PureText-Insert_in_Table.html
Feature: Insert text in table

  Scenario: Insert text in table and verify after saving and reopening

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

# Source: AOOTest-100_Table-Cell_Protect.html
Feature: Table Cell Protect

  Scenario: Test set table cell protect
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

