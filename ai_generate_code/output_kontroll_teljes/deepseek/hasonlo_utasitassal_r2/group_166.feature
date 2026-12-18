# Csoport: 166
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table Formatting and Content Tests in Writer

  Background:
    Given Open AOO
    And New a writer document

  Scenario: Set table border spacing to content and verify in ODT and DOC
    When insert a table and set all table cell border spacing to content
    Then the table border spacing to content is set successfully
    When save to odt, close and reopen to check the table cell border spacing to content
    Then the table cell border spacing to content is set as in step 2
    When save to doc, close and reopen to check the table cell border spacing to content
    Then the table cell border spacing to content is set as in step 2
    When close AOO
    Then close successfully

  Scenario Outline: Insert break for table and verify in ODT and DOC
    When Insert a table and insert a column break after table
    And insert break type "<breakType>"
    Then the inserted break for table is set successfully
    When save to <format>, close and reopen to check the inserted break for table
    Then the inserted break for table is the same as in step 2
    When close AOO
    Then close successfully

    Examples:
      | breakType                | format |
      | column_before            | odt    |
      | page_before              | odt    |
      | page_after               | odt    |
      | page_before&split_keep   | odt    |
      | page_endnote_before      | odt    |
      | page_envelop_before      | odt    |
      | page_firstpage_before    | odt    |
      | page_footnote_before     | odt    |
      | column_before            | doc    |
      | page_before              | doc    |
      | page_after               | doc    |
      | page_before&split_keep   | doc    |
      | page_endnote_before      | doc    |
      | page_envelop_before      | doc    |
      | page_firstpage_before    | doc    |
      | page_footnote_before     | doc    |

  Scenario: Insert text in table and verify in ODT and DOC
    When insert a table and input some text in table cell
    Then the text in table cell is set successfully
    When save to odt, close and reopen to check the text in table
    Then the text in table is the same as in step 2
    When save to doc, close and reopen to check the text in table
    Then the text in table is the same as in step 2
    When close AOO
    Then close successfully

  Scenario: Set table cell protect and verify in ODT and DOC
    When insert a table and set all table cell protect
    Then the table cell protect is set successfully
    When save to odt, close and reopen to check the table cell protect setting
    Then the table cell protect setting is as in step 2
    When save to doc, close and reopen to check the table cell protect setting
    Then the table cell protect setting is as in step 2
    When close AOO
    Then close successfully
