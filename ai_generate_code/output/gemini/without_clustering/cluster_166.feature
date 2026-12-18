# Cluster: 166
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-101_Table-TableBorderSpacingtoContent.html
Feature: Table border spacing to content verification

  Scenario: Test set table border spacing to content
    Given I open AOO
    And I create a new writer document
    When I insert a table and set all table cell border spacing to content
    Then the setting should be successful
    And I save to odt, close, and reopen to check the table cell border spacing to content
    And the setting should match the initial step
    And I save to doc, close, and reopen to check the table cell spacing to content
    And the setting should match the initial step
    And I close AOO
    Then the close operation should be successful

# Source: AOOTest-104_Table-Insert_Break.html
Feature: Table Insert Break

  Scenario: Test insert break for table
    Given Open AOO
    When New a writer document
    Then new successfully
    And Insert a table,and insert column break after table
    And setting successfully
    And repeat step 2 for 12 times,and insert break as column_before,page_before,page_after,page_before&split_keep together,page_endnote_before,page_envelop_before,page_firstpage_before,page_footnote_before,
    And setting successfully
    And save to odt,close and reopen to check the inserted break for table
    And same with step2&3
    And save to doc,close and reopen to chekc the inserted break for table
    And same with step2&3
    And close AOO
    Then close successfully

# Source: AOOTest-180_PureText-Insert_in_Table.html
Feature: Insert text in table

  Scenario: Test insert text in table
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

  Background:
    Given Open AOO
    And New a writer document

  Scenario Outline: Test table cell protect functionality
    Given insert a table,and set all table cell protect
    When save to <format>, close and reopen to check the table cell protect setting
    Then the setting should be as expected

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario: Close application
    Given close AOO
    Then close successfully

