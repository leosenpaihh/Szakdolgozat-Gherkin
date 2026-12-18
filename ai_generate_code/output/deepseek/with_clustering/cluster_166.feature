# Cluster: 166
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Table Formatting and Content Tests

  Background:
    Given Open AOO
    And New a writer document

  Scenario: Set table border spacing to content
    When insert a table and set all table cell border spacing to content
    Then setting successfully
    When save to odt, close and reopen to check the table cell border spacing to content
    Then setting as step 2
    When save to doc, close and reopen to check the table cell border spacing to content
    Then setting as step 2
    When close AOO
    Then close successfully

  Scenario: Insert break for table
    When insert a table and insert column break after table
    Then setting successfully
    When repeat step 2 for 12 times and insert break as column_before, page_before, page_after, page_before&split_keep_together, page_endnote_before, page_envelop_before, page_firstpage_before, page_footnote_before
    Then setting successfully
    When save to odt, close and reopen to check the inserted break for table
    Then same with step 2 and 3
    When save to doc, close and reopen to check the inserted break for table
    Then same with step 2 and 3
    When close AOO
    Then close successfully

  Scenario: Insert text in table
    When insert a table and input some text in table cell
    Then setting successfully
    When save to odt, close and reopen to check the text in table
    Then same with setting in step 2
    When save to doc, close and reopen to check the text in table
    Then same with setting in step 2
    When close AOO
    Then close successfully

  Scenario: Set table cell protect
    When insert a table and set all table cell protect
    Then setting successfully
    When save to odt, close and reopen to check the table cell protect setting
    Then setting as step 2
    When save to doc, close and reopen to check the table cell protect setting
    Then setting as step 2
    When close AOO
    Then close successfully