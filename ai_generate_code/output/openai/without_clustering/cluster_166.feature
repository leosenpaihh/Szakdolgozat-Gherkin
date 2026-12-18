# Cluster: 166
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-101_Table-TableBorderSpacingtoContent.html
Feature: Table Border Spacing to Content

  Background:
    Given Open Aoo

  Scenario: Test set table border spacing to content
    When New a writer document
    Then New successfully
    When insert a table
    And set all table cell border spacing to content
    Then setting successfully
    When save to odt
    And close and reopen to check the table cell border spacing to content
    Then setting as step 2
    When save to doc
    And close and reopen to check the table cell spacing to content
    Then setting as step 2
    When close AOO
    Then close successfully

# Source: AOOTest-104_Table-Insert_Break.html
Feature: Test insert break for table

  Background:
    Given Open AOO

  Scenario: Verify table insert break functionality
    When New a writer document
    Then new successfully
    When Insert a table, and insert column break after table
    Then setting successfully
    When repeat step 2 for 12 times, and insert break as column_before, page_before, page_after, page_before&split_keep together, page_endnote_before, page_envelop_before, page_firstpage_before, page_footnote_before
    Then setting successfully
    When save to odt
    And close and reopen to check the inserted break for table
    Then same with step 2 & 3
    When save to doc
    And close and reopen to check the inserted break for table
    Then same with step 2 & 3
    When close AOO
    Then close successfully

# Source: AOOTest-180_PureText-Insert_in_Table.html
Feature: Text Insertion in Table

  Background:
    Given the application AOO is open

  Scenario: Test insert text in table
    When I create a new writer document
    Then I should see "new successfully"
    
    When I insert a table and input some text in the table cell
    Then I should see "setting successfully"
    
    When I save the document as ODT, close and reopen
    Then I should see "same with setting in step 2"
    
    When I save the document as DOC, close and reopen
    Then I should see "same with setting in step 2"
    
    When I close AOO
    Then I should see "close successfully"

# Source: AOOTest-100_Table-Cell_Protect.html
Feature: Table Cell Protection in AOO

  Background:
    Given Open AOO

  Scenario: Verify table cell protect functionality
    When I create a new writer document
    Then I should see "New successfully"
    When I insert a table and set all table cell protect
    Then I should see "setting successfully"
    When I save the document as ODT
    And I close and reopen AOO
    Then I should see "setting as step2"
    When I save the document as DOC
    And I close and reopen AOO
    Then I should see "setting as step 2"
    When I close AOO
    Then I should see "close successfully"

