# Csoport: 166
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table operations and persistence in AOO Writer

Background:
Given AOO is opened

Scenario Outline: Table properties persistence test
Given I create a new writer document
When I perform "<TableAction>" on the table
And I save the document as "<Format>"
And I close and reopen the document
Then the table properties should remain as "<ExpectedResult>"
And I close AOO

Examples:
| TableAction                                                | Format | ExpectedResult        |
| set all table cell border spacing to content               | odt    | setting successfully  |
| set all table cell border spacing to content               | doc    | setting successfully  |
| insert a table and input some text in table cell           | odt    | same with step 2      |
| insert a table and input some text in table cell           | doc    | same with step 2      |
| insert a table,and set all table cell protect              | odt    | setting as step2      |
| insert a table,and set all table cell protect              | doc    | setting as step 2     |

Scenario: Verify insert break functionality in tables
Given I create a new writer document
When I insert a table and insert column break after table
And I repeat the operation for 12 times with different break types including column_before, page_before, page_after, page_before_split_keep_together, page_endnote_before, page_envelop_before, page_firstpage_before, and page_footnote_before
And I save to odt and close and reopen to check the inserted break
And I save to doc and close and reopen to check the inserted break
Then the breaks should be preserved as in the original settings
And I close AOO
