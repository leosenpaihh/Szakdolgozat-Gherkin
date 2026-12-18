# Cluster: 166
# AI: GEMINI
# Tesztesetek száma: 4

Feature: AOO Table Document Operations

Background:
Given AOO is open

Scenario Outline: Verify table settings persist after saving and reopening
Given a new writer document is created
And a table is inserted with <setting_action>
When the document is saved to "<format>"
And the document is closed and reopened
Then the table setting should match the original state

Examples:
| setting_action | format |
| all table cell border spacing to content | odt |
| all table cell border spacing to content | doc |
| all table cell protect | odt |
| all table cell protect | doc |
| some text in table cell | odt |
| some text in table cell | doc |

Scenario: Verify insert break functionality for tables
Given a new writer document is created
And a table is inserted
And a column break is inserted after the table
And the following breaks are inserted 12 times: column_before, page_before, page_after, page_before&split_keep together, page_endnote_before, page_envelop_before, page_firstpage_before, page_footnote_before
When the document is saved to "odt"
And the document is closed and reopened
Then the inserted breaks for the table should be preserved
When the document is saved to "doc"
And the document is closed and reopened
Then the inserted breaks for the table should be preserved
And AOO is closed