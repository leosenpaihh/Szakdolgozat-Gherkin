# Cluster: 4
# AI: GEMINI
# Tesztesetek száma: 6

Feature: Table Copy and Paste Operations in Text Documents

Background:
Given a new text document is opened
And a table is created and populated with data

Scenario Outline: Copying data between tables
Given the source data is a <source_type>
And the target is a <target_type>
When I copy the <source_type>
And I select a cell in the <target_type>
And I paste the data
Then the data is pasted starting from the selected cell
And data extending beyond the target columns are lost
And the table does not add new columns
And undo and redo operations work successfully

Examples:
| source_type | target_type |
| row         | inner table |
| column      | table       |
| column      | inner table |
| row         | table       |

Scenario Outline: Nested table internal copy operations
Given an inner table exists
When I copy the <source_type> within the inner table
And I paste into <target_location>
Then the operation <result>
And undo and redo operations work successfully

Examples:
| source_type | target_location                          | result                            |
| column      | the last cell of another row             | adds rows for copied data         |
| column      | the first cell in the last row           | succeeds                          |
| row         | the first cell in another row            | succeeds                          |
| row         | the first cell in the last row           | succeeds                          |
| row         | the middle cell                          | data beyond column limits is lost |